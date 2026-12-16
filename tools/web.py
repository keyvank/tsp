"""Publish the Typst chapters as a static, searchable book with native MathML."""
from html import escape, unescape
import json
from pathlib import Path
import re
import shutil
import subprocess

from manuscript import SRC

ROOT = SRC.parent
OUT = ROOT / "docs"
TITLE = "The Super Programmer"
HEAD = re.compile(r"<h([2-6])>(.*?)</h\1>", re.S)


def plain(text):
    text = re.sub(r'<img [^>]*alt="([^"]*)"[^>]*>', r" \1 ", text)
    return " ".join(unescape(re.sub(r"<[^>]*>", "", text)).split())


def compile_page(path, number=None):
    result = subprocess.run(
        ["typst", "compile", "--features", "html", "--format", "html",
         "--font-path", str(ROOT/"fonts"), "--ignore-system-fonts",
         "--diagnostic-format", "short", str(path), "-"],
        stdout=subprocess.PIPE, stderr=subprocess.PIPE, encoding="utf-8")
    for line in result.stderr.splitlines():
        if not line.startswith("warning: html export is under active development"):
            print(line)
    result.check_returncode()
    html = result.stdout
    head, body = html.split("<body>")
    styles = "".join(re.findall(r"<style>.*?</style>", head, re.S))
    body = body.split("</body>")[0]
    name = path.stem + ".html"
    if number is None:
        # A jacket has one searchable title but no chapter number or subsections.
        title = "Back cover"
        label = plain(body.split("</h1>")[0])
        return name, title, [], styles, body, [(name, title, label, plain(body))]
    sections = []
    ids = re.findall(r"^=+ .+ <([^>]+)>$", path.read_text(), re.M)
    assert len(set(ids)) == len(ids)

    def heading(m):
        level = int(m[1])-1
        title = plain(m[2])
        key = ids[len(sections)]
        sections.append((level, key, title))
        art = f'<img class="engraving" alt="" src="art/chapter-{number}.svg">' if level==1 and number<=6 else ""
        return f'<h{level} id="{key}"><a href="#{key}">{m[2]}</a></h{level}>{art}'

    body = HEAD.sub(heading, body)
    assert len(ids) == len(sections)
    # Typst expands tabs in raw text, but Make recipes must copy with a tab.
    body = re.sub(r'(<pre><code data-lang="Makefile">.*?</code></pre>)',
                  lambda m: m[0].replace("\n  ", "\n\t"), body, flags=re.S)
    fig = 0

    def caption(_):
        nonlocal fig
        fig += 1
        return f'<figcaption><b>Fig. {number}.{fig}</b> '

    body = body.replace("<table>", '<div class="scroll"><table>').replace("</table>", "</table></div>")
    body = re.sub("<figcaption>", caption, body)
    pages = re.split(r'<h[1-5] id="[^"]+">', body)[1:]
    assert len(pages)==len(sections)
    title = sections[0][2] if number else "Preface"
    search = [(name+"#"+key, title, label, plain(fragment))
              for (_,key,label),fragment in zip(sections, pages)]
    return name, title, sections, styles, body, search


def nav(pages, current):
    links = []
    for i, (file, title, sections, *_) in enumerate(pages):
        if not sections:
            active = ' aria-current="page"' if i == current else ""
            links.append(f'<a class="end-link" href="{file}"{active}>'
                         f'<span>◇</span>{escape(title)}</a>')
            continue
        opened = " open" if i == current else ""
        menu = "".join(f'<a class="level{level}" href="{file}#{key}">{escape(label)}</a>'
                       for level,key,label in sections if level>=2)
        mark = f"0{i}" if i<=6 else "◇"
        links.append(f'<details{opened}><summary><span>{mark}</span>'
                     f'<a href="{file}">{escape(title)}</a></summary>{menu}</details>')
    return "".join(links)


def site(pages, number, styles, content, title):
    return f"""<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{escape(title)} · {TITLE}</title>
{styles}<link rel="stylesheet" href="book.css">
<script defer src="reader.js"></script></head><body>
<a href="#book" class="skip">Skip to text</a>
<header><button id="contents" aria-expanded="false" aria-controls="chapters">Contents</button>
<a href="index.html">{TITLE}</a><button id="find">Search</button></header>
<nav id="chapters" aria-label="Contents">
<a class="brand" href="index.html">The Super<br>Programmer</a>
<p>Keyvan Kambakhsh</p>
<div class="quick"><a href="toc.html">Full contents</a><a href="8-glossary.html">Glossary</a></div>
{nav(pages, number)}
<a class="source" href="https://github.com/keyvank/tsp">Source on GitHub ↗</a></nav>
<main id="book">{content}</main>
<dialog><form method="dialog"><input type="search" aria-label="Search book" placeholder="Search the book" autocomplete="off">
<button>Close</button></form><div id="results" aria-live="polite"></div></dialog>
</body></html>
"""


def publish():
    pages = [compile_page(p, i) for i,p in enumerate(sorted(SRC.glob("[0-9]-*.typ")))]
    pages.append(compile_page(SRC/"back-cover.typ"))
    OUT.mkdir(exist_ok=True)
    for folder in ["art","assets"]:
        # Retire format changes (e.g. a diagram which used to be a PNG).
        for path in (OUT/folder).glob("*"):
            if path.suffix in (".svg", ".png") and not (SRC/folder/path.name).exists():
                path.unlink()
        shutil.copytree(SRC/folder, OUT/folder, dirs_exist_ok=True)
    shutil.copytree(ROOT/"fonts", OUT/"fonts", dirs_exist_ok=True)
    for file in ("book.css", "reader.js"):
        shutil.copyfile(ROOT/"web"/file, OUT/file)
    (OUT/".nojekyll").touch()
    index = []
    whole = []
    for i,(name, title, sections, styles, body, search) in enumerate(pages):
        index.extend(search)
        whole.append(body)
        label = "Reference" if i>6 else f"Chapter &nbsp;/&nbsp; 0{i}"
        if not i:
            body = ('<div class="jacket">'+body.split("</h1>")[0]+'</h1>'
                    '<i>A colorful introduction to engineering!</i>'
                    '<img src="art/knot.svg" alt=""><b>Keyvan Kambakhsh</b></div>'
                    + body.split("</h1>")[1])
        elif sections:
            body = f'<div class="eyebrow">{label}</div>'+body
        turns = ""
        if i:
            turns += f'<a href="{pages[i-1][0]}">← {escape(pages[i-1][1])}</a>'
        if i+1<len(pages):
            turns += f'<a href="{pages[i+1][0]}">{escape(pages[i+1][1])} →</a>'
        html = site(pages, i, styles, body + f'<footer>{turns}</footer>', title)
        (OUT/name).write_text(html, encoding="utf-8")
        if not i:
            (OUT/"index.html").write_text(html,encoding="utf-8")
    (OUT/"search.js").write_text("window.bookSearchIndex="+json.dumps(index, ensure_ascii=False)+";\n")
    (OUT/"print.html").write_text(site(pages,-1,pages[-1][3],"\n".join(whole),TITLE))
    toc = nav(pages,-1).replace("<details>", "<details open>")
    (OUT/"toc.html").write_text(site(pages,-1,"","<h1>Contents</h1>"+toc,"Contents"))
    (OUT/"404.html").write_text(site(pages,-1,"",'<h1>Page not found</h1><a href="index.html">Return to the book</a>',"404"))
    print(f"Published {len(pages)} reader pages, {len(index)} search entries")


if __name__ == "__main__":
    publish()
