"""Verify the correspondence between the manuscript, the PDF and the web book."""
from html import unescape
import json
import re
import xml.etree.ElementTree as ET

from manuscript import SRC, chapter


ROOT = SRC.parent
DOCS = ROOT / "docs"


def check_web():
    assets = set()
    chapters = sorted(SRC.glob("[0-9]-*.typ"))
    assert len(chapters) == 9
    expected_index = []
    counts = dict(headings=0, listings=0, equations=0, tables=0, figures=0)
    for path in [*chapters, SRC / "projects.typ"]:
        if path.stem == "projects":
            printed_counts = counts.copy()
            expected_index.append("back-cover.html")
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
        expected_index.extend(f"{path.stem}.html#{key}" for key in ids)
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
            assert all(len(line.expandtabs(4)) <= 72 for line in before.splitlines()), (path, i)
        counts["listings"] += len(snippets)
        names = re.findall(r'#plate\("([^"]+)"', source)
        assert len(names) == len(re.findall(r'<img src="assets/[^"]+" alt="[^"]+"', article)), path
        assert names == re.findall(r'<figure data-plate="([^"]+)"', article)
        assert len(names) == len(re.findall(r"<figcaption><b>.+?</b> .+?</figcaption>", article))
        counts["figures"] += len(names)
        assets.update(names)
    assert assets == {f.name for f in (SRC / "assets").iterdir()}
    assert assets == set(json.loads((SRC / "descriptions.json").read_text()))
    index = (DOCS / "search.js").read_text().strip()
    entries = json.loads(index.removeprefix("window.bookSearchIndex=").removesuffix(";"))
    assert [row[0] for row in entries] == expected_index
    cover = (DOCS / "back-cover.html").read_text().split('<main id="book">')[1].split('</article>')[0]
    assert 'src="art/bits-to-orbits.svg" alt="' in cover and "Need a planet? Same price." in cover
    assert cover + "</article></main>" in (DOCS / "print.html").read_text()
    for folder in ("art","assets","../fonts"):
        for file in (SRC / folder).iterdir():
            assert file.read_bytes() == (DOCS / file.parent.name / file.name).read_bytes(), file
            if file.suffix == ".svg":
                ET.parse(file)
    print("Web:", counts)
    return printed_counts


def check_donation(book, docs):
    """Keep the donation destination identical in print, online and on GitHub."""
    address = (SRC / "ethereum.txt").read_text().strip()
    assert re.fullmatch(r"0x[0-9a-fA-F]{40}", address)
    assert f"Ethereum (ETH): `{address}`" in (ROOT / "README.md").read_text()
    for name in ("7-reading.html", "print.html", "search.js"):
        assert (docs / name).read_text().count(address) == 1, docs / name
    dest = book.resolve_names()
    support = range(dest["support"]["page"], dest["glossary"]["page"])
    assert sum(book[n].get_text().count(address) for n in support) == 1, book.name


def check_navigation(book):
    """Compare actual PDF destinations and printed glossary pages with source labels."""
    titles = [re.findall(r"^(=+) .+ <([^>]+)>$", chapter(i), re.M) for i in range(9)]
    destinations = book.resolve_names()
    headings = [item for section in titles for item in section]
    assert len({key for _, key in headings}) == len(headings)
    for (marks, key), (level, _, page) in zip(headings, book.get_toc(), strict=True):
        assert len(marks) == level and destinations[key]["page"] == page - 1, key
    overview = [section[0][1] for section in titles]
    pairs = [[key for section in titles[i:i+2] for marks, key in section if len(marks) <= 2]
             for i in (1, 3, 5)]
    for n, expected in enumerate([overview, *pairs], 1):
        assert [x["nameddest"] for x in book[n].get_links()] == expected, n + 1
    first = destinations["glossary"]["page"]
    text = " ".join(book[i].get_text() for i in range(first, len(book)))
    pages = [int(x) for x in re.findall(r"\(p\.\s*(\d+)\)", text)]
    terms = re.findall(r'#trail\(\d+, "([^"]+)"\)', chapter(8))
    assert pages == [destinations[key]["page"] + 1 for key in terms]
    print(f"PDF navigation: {len(headings)} bookmarks, four contents pages, {len(terms)} terms")


def raster_images(page):
    if page.number in (0, len(page.parent)-1):
        # PyMuPDF's text extractor reports a vector gradient as a 72 dpi
        # preview. Check the actual PDF drawing operations on the cover:
        # it must have no raster images, including inline ones, at any dpi.
        assert not page.get_images() and all(
            kind != "fill-image" for kind, _ in page.get_bboxlog()
        ), "Covers must be entirely vector artwork"
        return ()
    return page.get_image_info()


def check_print_edition(book, reader, *, rtl=False):
    """Check the release mark, embedded fonts and outside folios on both bindings."""
    version = (SRC / "VERSION").read_text().strip()
    assert re.fullmatch(r"v\d+\.\d+\.\d+", version)
    assert version in book[0].get_text() and version in book.metadata["subject"]
    for name in ("index.html", "0-preface.html", "print.html"):
        cover = (reader / name).read_text().split('class="jacket front-cover">')[1].split("</div>")[0]
        assert f'<bdi dir="ltr">{version}</bdi>' in cover, name
    assert not book.needs_pass and book.xref_get_key(book.pdf_catalog(), "OutputIntents")[0] != "null"
    fonts = {f[0] for page in book for f in page.get_fonts(full=True)}
    for xref in fonts:
        assert book.extract_font(xref)[3], (book.name, "unembedded font", xref)
    for page in book:
        n = page.number + 1
        assert page.rotation == 0 and page.trimbox == page.rect, n
        if n <= 5 or n == len(book) or (n == len(book)-1 and not page.get_text().strip()):
            continue
        footer = page.get_text("words", clip=(0, 780, page.rect.width, page.rect.height))
        assert len(footer) == 1 and int(footer[0][4]) == n, (book.name, n, footer)
        outside_left = (n % 2 == 0) != rtl
        assert footer[0][0] < 100 if outside_left else footer[0][2] > 495, (book.name, n)
    print(f"{book.name}: {version}, {len(fonts)} embedded fonts, outside folios OK")


def check_pdf(counts):
    import pymupdf
    book = pymupdf.open(ROOT/"tsp.pdf")
    check_print_edition(book, DOCS)
    check_donation(book, DOCS)
    assert len(book.get_toc()) == counts["headings"]
    check_navigation(book)
    assert len(book) % 2 == 0, "Outside back cover must be on a verso"
    back = book[-1]
    assert "My kind of lab." in " ".join(back.get_text().split())
    assert "Need a planet? Same price." in " ".join(back.get_text().split())
    assert any(link.get("uri") == "https://keyvan.me/tsp" for link in back.get_links())
    captions = 0
    resolutions = []
    for number, page in enumerate(book,1):
        assert abs(page.rect.width-595.28)<.1 and abs(page.rect.height-841.89)<.1
        text = page.get_text()
        # The inside back may be blank for duplex printing.
        assert (text.strip() or number == len(book)-1) and "�" not in text, number
        captions += len(re.findall(r"FIG\. \d\.\d+",text))
        for block in page.get_text("blocks"):
            if 5 < number < len(book):
                assert 72 <= block[0] and block[2] <= 524, (number,block)
        for image in raster_images(page):
            rect = pymupdf.Rect(image["bbox"])
            resolutions.extend((image["width"]*72/rect.width, image["height"]*72/rect.height))
    assert captions == counts["figures"], captions
    assert min(resolutions) >= 300, min(resolutions)
    print(f"PDF: {len(book)} A4 pages; {captions} captions; minimum {min(resolutions):.1f} ppi")


if __name__ == "__main__":
    check_pdf(check_web())
