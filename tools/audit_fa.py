"""Verify Persian correspondence to the text, code and destinations of the original."""
from collections import Counter
from html import unescape
import json
import re
import xml.etree.ElementTree as ET

from audit import check_donation, check_print_edition, raster_images
from manuscript import SRC

FA = SRC / "fa"
OUT = SRC.parent / "docs/fa"
FENCE = re.compile(r"^```([^\n]*)\n(.*?)^```$", re.M | re.S)
HEAD = re.compile(r"^(=+) .+ <([^>]+)>$", re.M)
PERSIAN = re.compile(r"[آ-غفق-ی]")
INLINE = re.compile(r"`[^`\n]*`")
REFERENCE = re.compile(r'#(?:trail|lab|link|soundtrack|plate)\([^\n]*?\)\[?')
BLOCK = re.compile(r"^(?:=+ | *[-+] | +(?:table\.header\(|\[)|#(?:table\(|quote\()|```)")
DIGITS = str.maketrans("۰۱۲۳۴۵۶۷۸۹٫٬−", "0123456789.,-")


def math(text):
    return re.findall(r"(?<!\\)\$(.*?)(?<!\\)\$", INLINE.sub("", text), re.S)


def quantities(text):
    """Compare distinct printed decimals and multi-digit numbers, not number words.

    Small counts often become words, and a translator can repeat a quantity
    instead of using a pronoun. Code, math and table cells have stricter checks.
    """
    text = text.translate(DIGITS)
    text = re.sub(r"(?<=\d),(?=\d{3}(?!\d))", "", text)
    text = re.sub(r"(?<=\d) هزار(?![آ-ی])", "000", text)
    text = re.sub(r"منفیِ?\s*(?=\d)", "-", text)
    return set(re.findall(r"(?<![A-Za-z\d.])-?(?:\d+\.\d+|\d{2,})", text))


def passages(source):
    # Keep the location of each listing between the paragraphs that explain it.
    # Neither a print-only finale wrapper nor paragraph leading is a translation.
    source = FENCE.sub(lambda m: "```" + "\n" * m[0].count("\n"), source)
    for n, line in enumerate(source.splitlines(), 1):
        if line.strip() and line not in ("#finale[", "]") and not line.startswith("#set par("):
            yield n, line


def prose(line):
    line = REFERENCE.sub("", INLINE.sub("", line))
    return re.sub(r"(?<!\\)\$.*?(?<!\\)\$| <[^>]+>$", "", line)


def compare_passages(path, original, translated):
    """Allow reordering within a sentence, never between lessons or examples."""
    for_source = r"^// (?:program|example): .*$"
    assert re.findall(for_source, original, re.M) == re.findall(for_source, translated, re.M)
    original, translated = (re.sub(for_source, "", s, flags=re.M) for s in (original, translated))
    notice = r"^#quote\(block: true\)\[\nThe MIT License .*?^\]$"
    assert re.findall(notice, original, re.M | re.S) == re.findall(notice, translated, re.M | re.S)
    original, translated = (re.sub(notice, "", s, flags=re.M | re.S) for s in (original, translated))
    for (i, a), (j, b) in zip(passages(original), passages(translated), strict=True):
        where = f"{path.name}:{i} / fa:{j}"
        en, fa = prose(a), prose(b)
        if not a.startswith(("#", " ")) and re.search(r"[a-z]{3}", en):
            assert PERSIAN.search(fa), (where, "missing Persian text")
        if a == b:
            continue
        assert BLOCK.findall(a) == BLOCK.findall(b), (where, "block type")
        assert REFERENCE.findall(a) == REFERENCE.findall(b), (where, "references")
        assert Counter(INLINE.findall(a)) == Counter(INLINE.findall(b)), (where, "inline code")
        assert Counter(math(a)) == Counter(math(b)), (where, "math")
        for marker in ("*", "_"):
            assert en.count(marker) == fa.count(marker), (where, "emphasis")
        assert quantities(en) == quantities(fa), (where, quantities(en), quantities(fa))


def compare_guides():
    def lines(name):
        text = (SRC.parent/"examples"/name).read_text()
        text = re.sub(r"</?(?:span|div)\b[^>]*>", "", text)
        return [s for s in text.splitlines() if s.strip()]
    en, fa = lines("README.md"), lines("README.fa.md")
    assert FENCE.findall("\n".join(en)) == FENCE.findall("\n".join(fa))
    for i, (a, b) in enumerate(zip(en, fa, strict=True), 1):
        # Each guide links to the other and its own edition of the workshops.
        a = a.replace("](README.fa.md)", "](README.md)")
        b = b.replace("](../docs/fa/projects.html)", "](../docs/projects.html)")
        where = f"example guides, item {i}"
        assert a.startswith("|") == b.startswith("|"), where
        assert INLINE.findall(a) == INLINE.findall(b), where
        assert re.findall(r"\]\(([^)]+)\)", a) == re.findall(r"\]\(([^)]+)\)", b), where
        assert quantities(a) == quantities(b), where


def drawing(node):
    """Compare the original and localized artwork independently of outlined text."""
    tag = node.tag.split("}")[-1]
    if tag == "defs":  # font outlines
        return None
    if tag == "g" and "aria-label" in node.attrib:
        return "label"
    return tag, node.attrib, [drawing(child) for child in node]


def compare_readers(name, translated):
    page = (OUT.parent/name).read_text()
    original = page.split('<main id="book">')[1].split('</main>')[0]
    tags = r"<(h[1-5]|p|pre|li|ul|ol|table|tr|th|td|figure|figcaption|blockquote|strong|em)\b"
    assert re.findall(tags, original) == re.findall(tags, translated), (name, "reader structure")
    # Persian math has an extra direction attribute. Compare the full expressions.
    expressions = r"<math\b[^>]*>(.*?)</math>"
    en, fa = (Counter(re.findall(expressions, html, re.S)) for html in (original, translated))
    assert en == fa, (name, "MathML")
    cells = r"<td\b[^>]*>(.*?)</td>"
    en, fa = (re.findall(cells, html, re.S) for html in (original, translated))
    for i, (a, b) in enumerate(zip(en, fa, strict=True)):
        def values(html):
            text = unescape(re.sub(r"<[^>]*>", "", html)).translate(DIGITS)
            return re.findall(r"-?\d+(?:[.,]\d+)*|\b[UDXZ]+\b", text)
        assert values(a) == values(b), (name, "table cell", i, a, b)


def check_text():
    compare_guides()
    chapters = sorted(FA.glob("[0-9]-*.typ"))
    assert len(chapters) == 9
    desc = json.loads((FA/"descriptions.json").read_text())
    english_desc = json.loads((SRC/"descriptions.json").read_text())
    assert desc.keys() == english_desc.keys()
    assert all(PERSIAN.search(t) for t in desc.values())
    for file in desc:
        assert quantities(desc[file]) == quantities(english_desc[file]), file
    local = set(json.loads((FA/"localized.json").read_text()))
    assert local == {f.name for f in (FA/"assets").glob("*.svg")}
    for file in local:
        en, fa = (ET.parse(d/"assets"/file).getroot() for d in (SRC, FA))
        assert drawing(en) == drawing(fa), (file, "diagram geometry")
        assert (FA/"assets"/file).read_bytes() == (OUT/"assets"/file).read_bytes()

    links = []
    toc = []
    seen = []
    counts = Counter()
    for path in [*chapters, FA/"projects.typ"]:
        original, translated = (SRC/path.name).read_text(), path.read_text()
        name = path.stem + ".html"
        page = (OUT/name).read_text()
        assert '<html lang="fa" dir="rtl">' in page
        article = page.split('<main id="book">')[1].split('</main>')[0]
        compare_readers(name, article)
        assert FENCE.findall(original) == FENCE.findall(translated), path
        printed = re.findall(r"<pre><code[^>]*>(.*?)</code></pre>", article, re.S)
        for (_, code), rendered in zip(FENCE.findall(original), printed, strict=True):
            text = unescape(re.sub(r"<[^>]*>", "", rendered))
            assert code.expandtabs(4).rstrip() == text.expandtabs(4).rstrip(), path
        counts["listings"] += len(printed)
        if path.name == "0-preface.typ":
            # The translated companion guide has its own filename.
            original = original.replace("`examples/README.md`", "`examples/README.fa.md`")
        original = original.replace("`keyvan.me/tsp/projects.html`", "`keyvan.me/tsp/fa/projects.html`")
        compare_passages(path, original, translated)
        a = FENCE.sub("", original)
        b = FENCE.sub("", translated)
        assert "// LISTING" not in b and PERSIAN.search(b)
        assert HEAD.findall(a) == HEAD.findall(b), path
        assert all(PERSIAN.search(h) for h in re.findall(r"^=+ (.+) <", b, re.M)), path
        headings = HEAD.findall(b)
        if path.stem == "projects":
            links.append("back-cover.html")
        else:
            toc.append(headings)
        ids = [slug for _, slug in headings]
        assert ids == re.findall(r'<h[1-5] id="([^"]+)"', article), path
        links.extend(f"{name}#{slug}" for slug in ids)
        assert Counter(math(a)) == Counter(math(b)), path
        assert len(math(a)) == article.count('<math dir="ltr"'), path
        counts["equations"] += len(math(a))
        assert a.count("#table(") == b.count("#table(") == article.count("<table>"), path
        counts["tables"] += b.count("#table(")
        files = re.findall(r'#plate\("([^"]+)"', b)
        assert files == re.findall(r'<figure data-plate="([^"]+)"', article)
        assert len(files) == article.count("<figcaption>"), path
        for file in files:
            src = ("assets/" if file in local else "../assets/") + file
            assert f'src="{src}" alt="' in article and (OUT/src).is_file()
        seen += files

    assert set(seen) == set(desc)
    entries = json.loads((OUT/"search.js").read_text().strip().removeprefix(
        "window.bookSearchIndex=").removesuffix(";"))
    assert [entry[0] for entry in entries] == links
    jacket = (OUT/"back-cover.html").read_text().split('<main id="book">')[1].split('</article>')[0]
    assert "کیوان کامبخش" in jacket and "سیاره چطور؟ قیمتش همان است!" in jacket
    assert jacket + "</article></main>" in (OUT/"print.html").read_text()
    for path in OUT.glob("*.html"):
        page = path.read_text()
        for href in re.findall(r'(?:href|src)="([^"]+)"', page):
            if href.startswith(("http:", "https:", "mailto:")):
                continue
            dest, _, fragment = href.partition("#")
            target = OUT / (dest or path.name)
            assert target.is_file(), (path, href)
            if fragment:
                assert f'id="{fragment}"' in target.read_text(), (path, href)
    print(f"Persian reader: {len(links)} headings, {len(seen)} figures ({len(local)} re-lettered), {dict(counts)}")
    return toc


def check_print(toc):
    import pymupdf
    book = pymupdf.open(SRC.parent / "tsp-fa.pdf")
    check_print_edition(book, OUT, rtl=True)
    check_donation(book, OUT)
    assert len(book) % 2 == 0
    assert book.metadata["author"] == "کیوان کامبخش"
    assert book.metadata["title"] == "ابربرنامه‌نویس"
    assert any(link.get("uri") == "https://keyvan.me/tsp" for link in book[-1].get_links())
    dest = book.resolve_names()
    headings = [item for section in toc for item in section]
    for (marks, key), (level, _, page) in zip(headings, book.get_toc(), strict=True):
        assert len(marks) == level and dest[key]["page"] == page - 1, key
    overview = [section[0][1] for section in toc]
    pairs = [[key for section in toc[i:i+2] for marks, key in section if len(marks) <= 2]
             for i in (1, 3, 5)]
    for i, ids in enumerate([overview, *pairs], 1):
        assert Counter(x["nameddest"] for x in book[i].get_links()) == Counter(ids), i + 1
    terms = re.findall(r'#trail\(\d+, "([^"]+)"\)', (FA/"8-glossary.typ").read_text())
    linked = [link["nameddest"] for n in range(dest["glossary"]["page"], len(book) - 1)
              for link in book[n].get_links() if "nameddest" in link]
    assert set(linked) == set(terms), set(terms) - set(linked)
    glossary = " ".join(book[n].get_text() for n in range(dest["glossary"]["page"], len(book)-1))
    pages = [int(x) for x in re.findall(r"ص\.?\s*(\d+)", glossary)]
    assert pages == [dest[key]["page"] + 1 for key in terms], "Persian glossary page numbers"
    dpi = []
    for n, page in enumerate(book, 1):
        text = page.get_text()
        assert (text.strip() or n == len(book)-1) and "�" not in text, n
        assert abs(page.rect.width-595.28)<.1 and abs(page.rect.height-841.89)<.1
        if 5 < n < len(book):
            for block in page.get_text("blocks"):
                assert 72 <= block[0] and block[2] <= 524, (n, block)
        for image in raster_images(page):
            rect = pymupdf.Rect(image["bbox"])
            dpi.extend((image["width"]*72/rect.width, image["height"]*72/rect.height))
    assert min(dpi) >= 300, min(dpi)
    print(f"Persian PDF: {len(book)} A4 pages, {len(headings)} bookmarks, "
          f"{len(terms)} glossary terms, minimum {min(dpi):.1f} ppi")


if __name__ == "__main__":
    check_print(check_text())
