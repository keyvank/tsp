"""Prepare copies of the chapters for Pandoc's tex_math_double_backslash."""

import re
import sys
from pathlib import Path


def convert(text):
    # Pandoc understands the delimiters directly. Only the extra escaping
    # of matrix row breaks and the mdBook fence suffix need converting.
    lines = []
    in_code = False
    for line in text.splitlines(keepends=True):
        if line.startswith("```"):
            in_code = not in_code
            line = re.sub(r"^```(\w+)=$", r"```\1", line)
        elif not in_code:
            line = line.replace(r"\\\\", r"\\")
        lines.append(line)
    return "".join(lines)


if __name__ == "__main__":
    for name in sys.argv[1:]:
        path = Path(name)
        path.write_text(convert(path.read_text(encoding="utf-8")), encoding="utf-8")
