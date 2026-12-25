"""Verify the actual Think! model, including learning from different examples."""
from contextlib import redirect_stdout
from io import StringIO
import math
import runpy
from types import SimpleNamespace

from examples import EXAMPLES, check_current


def scores(m, prompt):
    return m.gpt(m.Graph(), m.encode(prompt)).to_list()[-1]


def guess(m, prompt):
    row = scores(m, prompt)
    return m.words[row.index(max(row))]


def check_prefixes(m):
    """Score one word at a time without ever supplying its answer."""
    losses = []
    for line in m.sentences:
        words = line.split()
        graph = m.Graph()
        full = m.gpt(graph, m.encode(" ".join(words[:-1]))).to_list()
        for i, target in enumerate(words[1:], 1):
            prompt = " ".join(words[:i])
            row = scores(m, prompt)
            assert row == full[i-1], f"Later words changed the scores for {prompt!r}"
            assert m.words[row.index(max(row))] == target, prompt
            losses.append(-math.log(m.softmax(row)[m.words.index(target)]))

        heads = [out for op, _, out in graph.ops if isinstance(op, m.MaskedSoftmax)]
        assert len(heads) == 2
        for head in heads:
            for i, weights in enumerate(head.to_list()):
                assert math.isclose(sum(weights), 1) and not any(weights[i+1:])

    assert m.exam(m.sentences) == (14, 14, round(sum(losses) / len(losses), 4))
    print("All 14 prefix predictions match; both heads ignore future words.")


def check_gradients(m):
    """Compare backpropagation through the entire model with changing one weight."""
    words = m.sentences[1].split()
    x = m.encode(" ".join(words[:-1]))
    loss = m.CrossEntropy(m.encode(" ".join(words[1:])))

    def forward(graph):
        return graph.apply(loss, m.gpt(graph, x))

    graph = m.Graph()
    grads = graph.backward(forward(graph))
    eps = 1e-6
    differences = []
    for p in m.parameters:
        for i, old in enumerate(p.data):
            try:
                p.data[i] = old + eps
                hi = forward(m.Graph()).data[0]
                p.data[i] = old - eps
                lo = forward(m.Graph()).data[0]
            finally:
                p.data[i] = old
            diff = abs((hi - lo) / (2 * eps) - grads[p].data[i])
            assert diff < 1e-7, (p.shape, i, diff)
            differences.append(diff)
    assert len(differences) == 1136
    print(f"{len(differences)} gradients checked; largest difference {max(differences):.2g}.")


def reset(m, seed):
    # Same initialization as matrix() in the chapter. Keep the tensor identities
    # so the two heads and the optimizer still refer to the same parameters.
    m.random.seed(seed)
    for p in m.parameters:
        p.data[:] = m.random_tensor(p.shape, 1 / math.sqrt(p.shape[0])).data


def fit(m, lines, passes):
    for _ in range(passes):
        for line in lines:
            loss = m.train(line)
            assert math.isfinite(loss), (line, loss)


def repeat_verb(m, seed):
    # Only train on matching pronouns. Test every *different* second pronoun.
    subjects = ["I", "we", "you", "they"]
    verbs = ["run", "sing"]
    lines = [f"{a} {v} and {a} {v}" for a in subjects for v in verbs]
    reset(m, seed)
    fit(m, lines, 100)
    seen = sum(guess(m, f"{a} {v} and {a}") == v for a in subjects for v in verbs)
    unseen = sum(guess(m, f"{a} {v} and {b}") == v
                 for a in subjects for b in subjects if a != b for v in verbs)
    return seen, unseen


def main():
    if not __debug__:
        raise SystemExit("Run without -O: verification needs assertions.")
    check_current()
    output = StringIO()
    with redirect_stdout(output):
        m = SimpleNamespace(**runpy.run_path(str(EXAMPLES / "4/think.py")))
    assert all(line in output.getvalue().splitlines() for line in m.sentences[1:])
    check_prefixes(m)
    check_gradients(m)
    trained = [p.data.copy() for p in m.parameters]
    prompts = ["we run fast and I", "you read book and I"]
    assert [guess(m, s) for s in prompts] == ["sing", "run"]

    seeds = (42, 0, 1, 2, 3, 4)
    for seed in seeds:
        reset(m, seed)
        before = m.exam(m.sentences)
        fit(m, m.sentences, 301)
        after = m.exam(m.sentences)
        assert after[:2] == (14, 14) and after[2] < before[2] / 10, (seed, before, after)
        if seed == 42:
            assert [p.data for p in m.parameters] == trained
        print(f"Seed {seed:2}: {before[0]}/14 -> {after[0]}/14, loss {before[2]:.4f} -> {after[2]:.4f}")

    reset(m, 42)
    fit(m, ["I run fast", "we run fast and I run fast", "you read book and I sing song"], 301)
    assert [guess(m, s) for s in prompts] == ["run", "sing"]
    print("Swapping the training endings reversed both predictions after 'and I'.")

    print("Separate repeat-the-verb task, 100 passes. Only the last word is scored:")
    for seed in seeds:
        seen, unseen = repeat_verb(m, seed)
        print(f"Seed {seed:2}: training {seen}/8, held out {unseen}/24")
        if seed == 42:
            assert (seen, unseen) == (8, 24)
            answer = guess(m, "I run and we")
            print(f"I run and we -> {answer}")
            assert answer == "run"


if __name__ == "__main__":
    main()
