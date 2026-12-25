"""Set side-by-side results without painting over a sample."""
from PIL import Image, ImageDraw, ImageFont

from plates import ASSETS, ROOT, TEAL, INK, LINE, RED, WHITE, WASH


def comparison(name, panels, columns=None, labels=None):
    """Uniform gutters and a small panel key above each original image."""
    columns = columns or len(panels)
    w, h = panels[0].size
    assert len(panels) % columns == 0 and all(im.size == (w, h) for im in panels)
    rows = len(panels) // columns
    scale = {"pyramids": 34, "filled": 26, "filtered": 18, "stairs": 36, "moon": 38}.get(name, 49)
    size = round(w * columns / scale)
    font = ImageFont.truetype(ROOT / "fonts/IBMPlexMono-SemiBold.otf", size)
    gutter, header = round(size * .64), round(size * 1.7)
    paper = Image.new("RGB", (columns*w + (columns-1)*gutter,
                              rows*(h+header) + (rows-1)*gutter), WHITE)
    pen = ImageDraw.Draw(paper)
    for i, panel in enumerate(panels):
        x = i % columns * (w+gutter)
        y = i // columns * (h+header+gutter)
        paper.paste(panel, (x, y+header))
        y += round(size*.57)
        pen.text((x, y), chr(65+i), TEAL, font, anchor="lm")
        right = x+w-1
        if labels:
            pen.text((right, y), labels[i], INK, font, anchor="rm")
            right -= round(pen.textlength(labels[i], font=font) + size*.42)
        pen.line((x+size, y, right, y), LINE, max(1, size//17))
    paper.save(ASSETS / (name + ".png"))


def detail(name, image, focus):
    """Keep the original render at left, enlarge an exact region on the right."""
    w, h = image.size
    cx, cy = [round(a*b) for a,b in zip(focus, (w,h))]
    radius = h // 10
    extent = (cx-radius, cy-radius, cx+radius, cy+radius)
    size = 6 * radius
    x, y = w+h//18, (h-size)//2
    sheet = Image.new("RGB", (x+size, h), WHITE)
    sheet.paste(image)
    sheet.paste(image.crop(extent).resize((size, size), Image.Resampling.NEAREST), (x,y))
    draw = ImageDraw.Draw(sheet)
    for color, lw in ((INK, 7), (WHITE, 4)):
        draw.rectangle(extent, outline=color, width=lw)
        draw.line([(cx+radius, cy), (w+(x-w)//2, cy), (x, h//2)], color, lw)
    draw.line((w,cy,w+(x-w)//2,cy,x,h//2), TEAL, 4)
    font = ImageFont.truetype(ROOT / "fonts/IBMPlexMono-SemiBold.otf", round(w/30))
    draw.text((x,y-w//40), "3×", TEAL, font, anchor="ls")
    draw.line((x+w//15,y-w//27,x+size,y-w//27), LINE, 3)
    sheet.save(ASSETS / f"{name}.png")


def study(name, image):
    """Add construction lines, sampling grids and scales to See!'s illustrations."""
    focus = {"checker": (.67, .13), "reflection": (.50, .58), "soft": (.68, .71)}
    if name in focus:
        detail(name, image, focus[name])
    elif name == "moon":
        sketch = Image.new("RGB", image.size, WASH)
        pen = ImageDraw.Draw(sketch)
        for x,y,r,color in ((300,300,260,TEAL), (345,260,210,RED)):
            pen.ellipse((x-r,y-r,x+r,y+r), outline=color, width=5)
            pen.line((x-13,y,x+13,y), color, 4)
            pen.line((x,y-13,x,y+13), color, 4)
        comparison(name, [sketch, image])
    elif name == "stairs":
        enlarged = image.resize((1152,960), Image.Resampling.NEAREST)
        pen = ImageDraw.Draw(enlarged)
        for x in range(0,1152,24):
            pen.line((x,0,x,960), LINE, 1)
        for y in range(0,960,24):
            pen.line((0,y,1152,y), LINE, 1)
        comparison(name, [enlarged.crop((0,y,1152,y+480)) for y in (0,480)], 1,
                   ["1 × 1", "4 × 4"])
    elif name == "waves":
        # Show the three channel readings over the full field, without rescaling
        # their intensities or changing the composite.
        w,h = image.size
        width = round(w * (h//3-12) / h)
        sheet = Image.new("RGB", (w+24+width,h), WHITE)
        sheet.paste(image)
        for i,channel in enumerate(image.split()):
            bands = [Image.new("L",image.size)]*3
            bands[i] = channel
            band = Image.merge("RGB", bands).resize((width,h//3-12))
            sheet.paste(band, (w+24, i*(h//3+6)))
        sheet.save(ASSETS / "waves.png")
    elif name == "gradient":
        sheet = Image.new("RGB", (image.width, image.height+84), WHITE)
        sheet.paste(image)
        font = ImageFont.truetype(ROOT / "fonts/IBMPlexMono-SemiBold.otf", 40)
        pen = ImageDraw.Draw(sheet)
        for i in range(5):
            x = round((image.width-1)*i/4)
            pen.line((x,image.height,x,image.height+22), TEAL, 5)
            anchor = ("l" if i == 0 else "r" if i == 4 else "m") + "t"
            pen.text((x,image.height+36), f"{i/4:g}", INK, font, anchor=anchor)
        sheet.save(ASSETS / "gradient.png")
    else:
        image.save(ASSETS / f"{name}.png")
