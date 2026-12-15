"""Verify the correspondence between the manuscript, the PDF and the web book."""
from html import unescape
from pathlib import Path
import re
import xml.etree.ElementTree as ET

from manuscript import SRC


ROOT = SRC.parent
DOCS = ROOT / "docs"


def check_web():
    assets = set()
    chapters = sorted(SRC.glob("[0-9]-*.typ"))
    assert len(chapters) == 7
    counts = dict(headings=0, listings=0, equations=0, tables=0, figures=0)
    for path in chapters:
        source = path.read_text()
        page = (DOCS / (path.stem + ".html")).read_text()
        article = page.split('<main id="book">')[1].split('</main>')[0]
        prose = re.sub(r"^```.*?^```", "", source, flags=re.M | re.S)
        assert not re.search(r"\[(TODO|IMG|MARKER|POINTER)|^-----+$|^=+ .+\n\s*\Z",
                             prose, re.M), path
        headings = re.findall("^=+ ", prose, re.M)
        assert len(headings) == len(re.findall(r"<h[1-5] id=", article)), path
        counts["headings"] += len(headings)
        ids = re.findall(r' id="([^"]+)"', article)
        assert len(ids)==len(set(ids)), path
        for href in re.findall(r'href="([^"]*)"', page):
            if href.startswith(("http:", "https:", "mailto:")):
                continue
            file, _, fragment = href.partition("#")
            target = DOCS / (file or path.stem+".html")
            assert target.is_file(), (path, file)
            if fragment:
                assert f'id="{fragment}"' in target.read_text(), (path, href)
        # A dropped align wrapper can silently discard every table in HTML.
        n = prose.count("#table(")
        assert n == article.count("<table>") == article.count("</table>"), path
        counts["tables"] += n
        n = len(re.findall(r"(?<!\\)\$", re.sub(r"`[^`\n]+`", "", prose)))
        assert n == 2*article.count("<math"), (path,n,article.count("<math"))
        counts["equations"] += n//2
        snippets = re.findall(r"^```[^\n]*\n(.*?)^```", source, re.M | re.S)
        printed = re.findall(r"<pre><code[^>]*>(.*?)</code></pre>", article, re.S)
        assert len(snippets)==len(printed), path
        for i,(before,after) in enumerate(zip(snippets,printed)):
            text = unescape(re.sub(r"<[^>]*>", "", after))
            assert text.expandtabs(4).rstrip() == before.expandtabs(4).rstrip(), (path,i)
        counts["listings"] += len(snippets)
        names = re.findall(r'#plate\("([^"]+)"', source)
        assert names == re.findall(r'<figure data-plate="([^"]+)"', article)
        assert len(names) == len(re.findall(r"<figcaption><b>.+?</b> .+?</figcaption>", article))
        counts["figures"] += len(names)
        assets.update(names)
    assert assets == {f.name for f in (SRC / "assets").iterdir()}
    for folder in ("art","assets","../fonts"):
        for file in (SRC / folder).iterdir():
            assert file.read_bytes() == (DOCS / file.parent.name / file.name).read_bytes(), file
            if file.suffix == ".svg":
                ET.parse(file)
    print("Web:", counts)
    return counts


def check_pdf(counts):
    import pymupdf
    book = pymupdf.open(ROOT/"tsp.pdf")
    assert len(book.get_toc()) == counts["headings"]
    captions = 0
    resolutions = []
    for number, page in enumerate(book,1):
        assert abs(page.rect.width-595.28)<.1 and abs(page.rect.height-841.89)<.1
        text = page.get_text()
        assert text.strip() and "�" not in text, number
        captions += len(re.findall(r"FIG\. \d\.\d+",text))
        for block in page.get_text("blocks"):
            if number > 4:
                assert 72 <= block[0] and block[2] <= 524, (number,block)
        for image in page.get_image_info():
            resolutions.append(round(image["width"]*72/pymupdf.Rect(image["bbox"]).width))
    assert captions == counts["figures"], captions
    assert min(resolutions) >= 260, min(resolutions)
    print(f"PDF: {len(book)} A4 pages; {captions} captions; minimum {min(resolutions)} dpi")


if __name__ == "__main__":
    check_pdf(check_web())
