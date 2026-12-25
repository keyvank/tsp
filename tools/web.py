"""Publish the Typst chapters as a static, searchable book with native MathML."""
from html import escape, unescape
import argparse
import json
import re
import shutil
import subprocess

from manuscript import SRC

ROOT = SRC.parent
OUT = ROOT / "docs"
TITLE = "The Super Programmer"
FA_TITLE = "ابربرنامه‌نویس"
HEAD = re.compile(r"<h([2-6])>(.*?)</h\1>", re.S)
FA_DIGITS = str.maketrans("0123456789", "۰۱۲۳۴۵۶۷۸۹")
STARTS = set(json.loads((SRC / "starts.json").read_text()))
STOPS = set(json.loads((SRC / "stops.json").read_text()))


def plain(text):
    text = re.sub(r'<img [^>]*alt="([^"]*)"[^>]*>', r" \1 ", text)
    return " ".join(unescape(re.sub(r"<[^>]*>", "", text)).split())


def compile_page(path, number=None):
    fa = path.parent == SRC/"fa"
    prefix = "../" if fa else ""
    result = subprocess.run(
        ["typst", "compile", "--features", "html", "--format", "html",
         "--root", str(SRC),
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
        title = "پشت جلد" if fa else "Back cover"
        label = plain(body.split("<h1>", 1)[1].split("</h1>", 1)[0])
        return name, title, [], styles, body, [(name, title, label, plain(body))]
    sections = []
    source = path.read_text()
    ids = re.findall(r"^=+ .+ <([^>]+)>$", source, re.M)
    assert len(set(ids)) == len(ids)

    def heading(m):
        level = int(m[1])-1
        title = plain(m[2])
        key = ids[len(sections)]
        sections.append((level, key, title))
        art = f'<img class="engraving" alt="" src="{prefix}art/chapter-{number}.svg">' if level==1 and number<=6 else ""
        return f'<h{level} id="{key}"><a href="#{key}">{m[2]}</a></h{level}>{art}'

    body = HEAD.sub(heading, body)
    assert len(ids) == len(sections)
    # Typst expands tabs to spaces. Make recipes need literal tabs when copied.
    recipes = iter(re.findall(r"^```makefile\n(.*?)\n^```$", source, re.M | re.S))
    body = re.sub(r'(<pre><code data-lang="makefile">).*?(</code></pre>)',
                  lambda m: m[1] + escape(next(recipes)) + m[2], body, flags=re.S)
    fig = 0

    def caption(_):
        nonlocal fig
        fig += 1
        if fa:
            return f'<figcaption><b>شکل {number}٫{fig}</b> '.translate(FA_DIGITS)
        return f'<figcaption><b>Fig. {number}.{fig}</b> '

    body = body.replace("<table>", '<div class="scroll"><table>').replace("</table>", "</table></div>")
    body = re.sub("<figcaption>", caption, body)
    if fa:
        body = re.sub(r"<math\b", '<math dir="ltr"', body)
    pages = re.split(r'<h[1-5] id="[^"]+">', body)[1:]
    assert len(pages)==len(sections)
    title = sections[0][2] if number else ("پیشگفتار" if fa else "Preface")
    search = [(name+"#"+key, title, label, plain(fragment))
              for (_,key,label),fragment in zip(sections, pages)]
    return name, title, sections, styles, body, search


def nav(pages, current, fa=False):
    links = []
    for i, (file, title, sections, *_) in enumerate(pages):
        if not sections:
            active = ' aria-current="page"' if i == current else ""
            links.append(f'<a class="end-link" href="{file}"{active}>'
                         f'<span>◇</span>{escape(title)}</a>')
            continue
        opened = " open" if i == current else ""
        menu = "".join(f'<a class="level{level}" href="{file}#{key}">'
                       f'{" + " if key in STARTS else ""}{escape(label)}'
                       f'{" •" if key in STOPS else ""}</a>'
                       for level,key,label in sections if level>=2)
        mark = f"0{i}" if i<=6 else "◇"
        if fa:
            mark = mark.translate(FA_DIGITS)
        links.append(f'<details{opened}><summary><span>{mark}</span>'
                     f'<a href="{file}">{escape(title)}</a></summary>{menu}</details>')
    return "".join(links)


def site(pages, number, styles, content, title, *, fa=False, filename=None):
    filename = filename or pages[number][0]
    book = FA_TITLE if fa else TITLE
    author = "کیوان کامبخش" if fa else "Keyvan Kambakhsh"
    brand = FA_TITLE if fa else "The Super<br>Programmer"
    lang = 'lang="fa" dir="rtl"' if fa else 'lang="en"'
    prefix = "../" if fa else ""
    alternate = "../" if fa else "fa/"
    other, other_title = ("en", "English") if fa else ("fa", "فارسی")
    contents, glossary = ("فهرست", "واژه‌نامه") if fa else ("Contents", "Glossary")
    find, search = ("جست‌وجو", "جست‌وجو در کتاب") if fa else ("Search", "Search the book")
    extra = '<link rel="stylesheet" href="persian.css">' if fa else ""
    return f"""<!doctype html>
<html {lang}><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{escape(title)} · {book}</title>
{styles}<link rel="stylesheet" href="{prefix}book.css">{extra}
<script defer src="{prefix}reader.js"></script></head><body>
<a href="#book" class="skip">{"رفتن به متن" if fa else "Skip to text"}</a>
<header><button id="contents" aria-expanded="false" aria-controls="chapters">{contents}</button>
<a href="index.html">{book}</a><button id="find">{find}</button></header>
<nav id="chapters" aria-label="{contents}">
<a class="brand" href="index.html">{brand}</a>
<p>{author}</p>
<div class="quick"><a href="toc.html">{"فهرست کامل" if fa else "Full contents"}</a><a href="8-glossary.html">{glossary}</a><a id="language" lang="{other}" hreflang="{other}" href="{alternate}{filename}">{other_title}</a></div>
{nav(pages, number, fa)}
<a class="source" href="https://github.com/keyvank/tsp">{"متن و کد کتاب در گیت‌هاب" if fa else "Source on GitHub"} ↗</a></nav>
<main id="book">{content}</main>
<dialog><form method="dialog"><input type="search" dir="auto" aria-label="{search}" placeholder="{search}" autocomplete="off">
<button>{"بستن" if fa else "Close"}</button></form><div id="results" aria-live="polite"></div></dialog>
</body></html>
"""


def assets():
    OUT.mkdir(exist_ok=True)
    for folder in ["art","assets"]:
        # Retire format changes (e.g. a diagram which used to be a PNG).
        for path in (OUT/folder).glob("*"):
            if path.suffix in (".svg", ".png") and not (SRC/folder/path.name).exists():
                path.unlink()
        shutil.copytree(SRC/folder, OUT/folder, dirs_exist_ok=True)
    shutil.copytree(ROOT/"fonts", OUT/"fonts", dirs_exist_ok=True)
    colors = json.loads((SRC / "visuals.json").read_text())["palette"]
    variables = ":root{" + "".join(f"--{k}:{v};" for k,v in colors.items()) + "}\n"
    (OUT / "book.css").write_text(variables + (ROOT / "web/book.css").read_text())
    shutil.copyfile(ROOT/"web/reader.js", OUT/"reader.js")
    (OUT/".nojekyll").touch()


def publish(fa=False):
    src, out = (SRC/"fa", OUT/"fa") if fa else (SRC, OUT)
    pages = [compile_page(p, i) for i,p in enumerate(sorted(src.glob("[0-9]-*.typ")))]
    assert len(pages) == 9
    labels = {key for _, _, sections, *_ in pages for level, key, _ in sections if level == 2}
    assert STARTS | STOPS <= labels, (STARTS | STOPS) - labels
    companion = compile_page(src/"projects.typ", len(pages))
    pages.append(compile_page(src/"back-cover.typ"))
    navigation = [*pages, companion]
    if fa:
        shutil.copytree(src/"assets", out/"assets", dirs_exist_ok=True)
        shutil.copyfile(ROOT/"web/persian.css", out/"persian.css")
    index = []
    whole = []
    for i,(name, title, sections, styles, body, search) in enumerate(pages):
        index.extend(search)
        if not i:
            front = json.loads((SRC/"front-cover.json").read_text())["fa" if fa else "en"]
            art = "../art" if fa else "art"
            author = "کیوان کامبخش" if fa else "Keyvan Kambakhsh"
            version = escape((SRC/"VERSION").read_text().strip())
            first, rest = body.split("</h1>", 1)
            body = (f'<div class="jacket front-cover">{first}</h1><i>{escape(front["subtitle"])}</i>'
                    f'<img src="{art}/horizon.svg" alt="{escape(front["alt"])}" '
                    f'width="1440" height="1120"><b>{author}<bdi dir="ltr">{version}</bdi></b></div>{rest}')
        whole.append(body)
        if i and sections:
            label = "Reference" if i>6 else f"Chapter &nbsp;/&nbsp; 0{i}"
            if fa:
                label = "پیوست" if i>6 else f"فصل ۰{i}".translate(FA_DIGITS)
            body = f'<div class="eyebrow">{label}</div>'+body
        turns = ""
        if i:
            turns += f'<a href="{pages[i-1][0]}">{"→" if fa else "←"} {escape(pages[i-1][1])}</a>'
        if i+1<len(pages):
            turns += f'<a href="{pages[i+1][0]}">{escape(pages[i+1][1])} {"←" if fa else "→"}</a>'
        html = site(navigation, i, styles, body + f'<footer>{turns}</footer>', title, fa=fa)
        (out/name).write_text(html, encoding="utf-8")
        if not i:
            (out/"index.html").write_text(html,encoding="utf-8")
    # The workshops are searchable but outside the book's print and page-turn order.
    name, title, _, styles, body, search = companion
    (out/name).write_text(site(navigation, len(pages), styles, body, title, fa=fa), encoding="utf-8")
    index.extend(search)
    (out/"search.js").write_text("window.bookSearchIndex="+json.dumps(index, ensure_ascii=False)+";\n")
    toc = nav(navigation,-1,fa).replace("<details>", "<details open>")
    contents = "فهرست" if fa else "Contents"
    legend = ("شروع مستقل با فایل‌های آماده · • مکث پس از بخش" if fa else
              "Start here with the examples · • Pause after this section")
    quick = ('<p><a href="2-hear.html#let-your-computer-speak">'
             + ('پنج ثانیه نُت لا' if fa else 'Five seconds of A')
             + ' · <code>music.py</code></a> / <a href="3-see.html#anatomy-of-a-computer-image">'
             + ('چهار پیکسل' if fa else 'Four pixels') + ' · <code>pictures.py</code></a></p>')
    missing = ('<h1>صفحه پیدا نشد</h1><a href="index.html">بازگشت به کتاب</a>' if fa else
               '<h1>Page not found</h1><a href="index.html">Return to the book</a>')
    for filename, title, content in [
            ("print.html", FA_TITLE if fa else TITLE, "\n".join(whole)),
            ("toc.html", contents, f"<h1>{contents}</h1>{quick}<p>+ {legend}</p>"+toc),
            ("404.html", "404", missing)]:
        styles = pages[1][3] if filename == "print.html" else ""
        (out/filename).write_text(site(navigation,-1,styles,content,title,fa=fa,filename=filename))
    print(f"Published {len(navigation)} reader pages, {len(index)} search entries")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fa", action="store_true", help="only rebuild the Persian reader")
    args = parser.parse_args()
    assets()
    if not args.fa:
        publish()
    publish(fa=True)
