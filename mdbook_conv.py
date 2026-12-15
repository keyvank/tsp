"""mdBook preprocessor for the manuscript's figure and code conventions."""

import html
import json
import re
import sys


FIGURE = re.compile(
    r"!\[(.+)\]\((assets/[^)]+)\)(?:\{\s*width=(\d+)px\s*\})?"
)


def convert(text):
    in_code = False
    for line in text.splitlines():
        if line.startswith("```"):
            in_code = not in_code
            yield re.sub(r"^```(\w+)=$", r"```\1", line)
        elif not in_code and (match := FIGURE.fullmatch(line.strip())):
            caption, path, width = match.groups()
            caption = html.escape(caption, quote=False)
            alt = html.escape(match[1].replace("*", ""))
            caption = re.sub(r"\*([^*]+)\*", r"<em>\1</em>", caption)
            size = f' width="{width}"' if width else ""
            yield '<figure style="text-align: center">'
            yield f'<img src="{html.escape(path)}" alt="{alt}"{size}>'
            yield f"<figcaption>{caption}</figcaption>"
            yield "</figure>"
        else:
            yield line


def process(sections):
    for item in sections:
        if chapter := item.get("Chapter"):
            chapter["content"] = "\n".join(convert(chapter["content"])) + "\n"
            process(chapter["sub_items"])


if __name__ == "__main__":
    if sys.argv[1:2] == ["supports"]:
        sys.exit(0 if sys.argv[2] == "html" else 1)
    _, book = json.load(sys.stdin)
    process(book["sections"])
    json.dump(book, sys.stdout)
