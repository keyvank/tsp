from collections import deque

def route(blocked):
    start, finish = (0, 2), (4, 2)
    queue = deque([start])
    parent = {start: None}
    wave = {start: 0}
    while queue:
        x, y = queue.popleft()
        for u, v in [(x-1, y), (x+1, y), (x, y-1), (x, y+1)]:
            q = u, v
            if not (0 <= u < 5 and 0 <= v < 5):
                continue
            if q in blocked or q in parent:
                continue
            parent[q] = x, y
            wave[q] = wave[x, y] + 1
            queue.append(q)

    for y in range(5):
        print(*(wave.get((x, y), ".") for x in range(5)))
    if finish not in parent:
        return None
    path = []
    p = finish
    while p is not None:
        path.append(p)
        p = parent[p]
    return path[::-1]

wire = {(2, 1), (2, 2), (2, 3)}
print(route(wire))
print(route(wire | {(2, 0), (2, 4)}))
