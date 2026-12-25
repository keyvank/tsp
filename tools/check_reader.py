"""Optional Chromium pass against a disposable, offline copy of docs/."""
import os
from pathlib import Path
import shutil
import tempfile

from playwright.sync_api import sync_playwright


ROOT = Path(__file__).resolve().parents[1]


def check_pages(page, folder, width):
    for path in [folder/"projects.html", *sorted(folder.glob("[0-9]-*.html"))]:
        page.goto(path.as_uri())
        page.evaluate("document.fonts.ready")
        page.evaluate("""Promise.all(Array.from(document.images, image => {
            image.loading = 'eager';
            return image.decode();
        }))""")
        assert page.evaluate("document.documentElement.scrollWidth") == width, (path, width)
        if path.name == "3-see.html":
            figure = page.locator('figure[data-plate="utah.png"]')
            figure.locator(".plate-open").click()
            viewer = page.locator(".lightbox[open]")
            viewer.locator("img").evaluate("img => img.decode()")
            assert viewer.locator("img").get_attribute("alt") == figure.locator("img").get_attribute("alt")
            viewer.locator(".larger").click()
            assert viewer.locator(".canvas").evaluate("e => e.scrollWidth > e.clientWidth")
            viewer.locator(".fit").click()
            page.keyboard.press("Escape")
            assert figure.locator("button").evaluate("e => e === document.activeElement")


def check(browser, book):
    errors = []
    for width in (1280, 640, 375, 320):
        mobile = width < 950
        page = browser.new_page(viewport={"width": width, "height": 820}, has_touch=mobile)
        page.set_default_timeout(6000)
        page.on("pageerror", lambda error: errors.append(str(error)))
        check_pages(page, book, width)
        page.click("footer a[href='back-cover.html']")
        page.wait_for_url("**/back-cover.html")
        page.evaluate("document.fonts.ready")
        page.locator(".back-cover img").evaluate("img => img.decode()")
        assert page.evaluate("document.documentElement.scrollWidth") == width
        page.click("footer a[href='8-glossary.html']")
        page.locator("main a").filter(has_text="Hamming code").click()
        page.wait_for_url("**/2-hear.html#hamming")
        if mobile:
            page.tap("#contents")
            page.tap("nav a[href='toc.html']")
        else:
            page.click("nav a[href='toc.html']")
        page.locator("main a").filter(has_text="Teaching a single gate").click()
        page.wait_for_url("**/4-think.html#derivative-of-the-tunable-gate")
        page.keyboard.press("/")
        page.fill("input", "the")
        page.wait_for_selector("#results p")
        assert page.locator("#results a").count() == 30
        page.fill("input", "Mandelbrot")
        page.keyboard.press("Enter")
        page.wait_for_url("**/3-see.html#draw-mandelbrot-set-like-a-pro")
        if mobile:
            page.click("#contents")
        page.click("#language")
        page.wait_for_url("**/fa/3-see.html#draw-mandelbrot-set-like-a-pro")
        assert page.locator("html").get_attribute("dir") == "rtl"
        for selector in ("pre", "code", "math"):
            assert page.locator(selector).first.evaluate("e => getComputedStyle(e).direction") == "ltr"
        check_pages(page, book/"fa", width)
        page.click("footer a[href='back-cover.html']")
        page.wait_for_url("**/fa/back-cover.html")
        page.evaluate("document.fonts.ready")
        assert page.evaluate("document.documentElement.scrollWidth") == width
        page.keyboard.press("/")
        # Arabic kaf/yeh and an ordinary space instead of a half-space.
        page.fill("input", "كيوان كامبخش")
        page.wait_for_selector("#results a[href='back-cover.html']")
        page.fill("input", "برنامه نويس")
        page.wait_for_selector("#results a")
        page.close()
        print(f"{width}px: both editions, images, language switch, navigation and search OK")

    page = browser.new_page()
    page.set_default_timeout(6000)
    page.on("pageerror", lambda error: errors.append(str(error)))
    page.goto((book / "6-fly.html").as_uri())
    button = page.locator("button.copy").first
    for denied in (False, True):
        # Capture exactly what would be copied without modifying the user's clipboard.
        page.evaluate("""denied => {
            navigator.clipboard.writeText = async text => {
                if (denied) throw Error("Copy denied");
                window.copied = text;
            };
        }""", denied)
        button.click()
        expected = "Selected" if denied else "Copied"
        page.wait_for_function("s => document.querySelector('.copy').textContent === s", arg=expected)
        text = page.evaluate("getSelection().toString()" if denied else "window.copied")
        assert text == page.locator("pre code").first.text_content()

    # file: requests can bypass network interception. Remove only the test copy.
    (book / "search.js").unlink()
    page.click("#find")
    page.wait_for_selector("#results a[href='toc.html']")
    page.fill("input", "Mandelbrot")
    assert "unavailable" in page.locator("#results").text_content()
    page.click("dialog button")
    shutil.copyfile(ROOT / "docs/search.js", book / "search.js")
    page.click("#find")
    page.wait_for_selector("#results a[href*='3-see.html']")
    assert page.input_value("input") == "Mandelbrot"
    assert not errors, errors
    print("Copy, selection fallback and recovery after missing index OK")


if __name__ == "__main__":
    (ROOT / "build").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=ROOT / "build") as folder, sync_playwright() as pw:
        book = shutil.copytree(ROOT / "docs", Path(folder) / "book")
        browser = pw.chromium.launch(executable_path=os.environ.get("CHROMIUM"))
        check(browser, book)
        browser.close()
