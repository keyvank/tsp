"""Re-letter the book's explanatory diagrams in Persian from the original SVGs.

The English generators store each piece of lettering as an outlined group.
Reuse its position, scale and colour; shape a whole Persian run before drawing
outlines. Technical identifiers and the GPT's literal input words stay intact.
"""
import json
import re
import xml.etree.ElementTree as ET

import uharfbuzz as hb
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.ttLib import TTFont

from plates import ROOT, ASSETS, face, letter


LABELS = {
    "Prompt": "سفارش", "small cross": "ضربدر کوچک", "large cross": "ضربدر بزرگ",
    "small plus": "جمع کوچک", "large plus": "جمع بزرگ",
    "small square": "مربع کوچک", "large square": "مربع بزرگ",
    "Cornea": "قرنیه", "Lens": "عدسی", "Retina": "شبکیه", "Optic disc": "دیسک بینایی",
    "Optic nerve": "عصب بینایی", "Thalamus": "تالاموس", "Visual cortex": "قشر بینایی",
    "Receptive field": "میدان گیرنده", "Spot": "لکه", "Vertical": "عمودی", "Horizontal": "افقی",
    "Shared filter": "فیلتر مشترک", "Private": "اختصاصی", "Shared": "مشترک",
    "Training": "آموزش", "Shifted": "جابه‌جایی", "Pixels": "پیکسل‌ها",
    "First layer": "لایهٔ اول", "Second layer": "لایهٔ دوم", "Seed": "بذر",
    "Patches": "تکه‌ها", "Attention": "توجه",
    "Half a turn later": "نیم دور بعد", "Commutator": "کموتاتور", "Brush": "جاروبک",
    "Brake": "ترمز", "Current (A)": "جریان (آمپر)", "Speed (rad/s)": "سرعت (رادیان بر ثانیه)",
    "Stator": "استاتور", "Cage rotor": "روتور قفسی", "Bars": "میله‌ها", "End rings": "حلقه‌های دو سر",
    "Rotating field": "میدان چرخان", "Single phase": "تک‌فاز", "Main": "اصلی", "Auxiliary": "کمکی",
    "Separation": "جدایی", "Second stage": "مرحلهٔ دوم", "First stage": "مرحلهٔ اول",
    "Launch": "پرتاب", "Entry burn": "ترمز هنگام ورود", "Grid fin": "بالک مشبک",
    "Grid fins": "بالک‌های مشبک", "Landing burn": "ترمز فرود", "Drone ship": "کشتی بی‌سرنشین",
    "Legs": "پایه‌ها", "Height (m)": "ارتفاع (متر)", "Plan": "برنامه", "Measured": "اندازه‌گیری",
    "Errors": "خطاها", "Height error (m)": "خطای ارتفاع (متر)", "Thrust (kN)": "رانش (کیلونیوتن)",
    "Exhaust": "گاز خروجی", "Center of mass": "مرکز جرم", "Thrust": "رانش", "Weight": "وزن",
    "Thrust components": "مؤلفه‌های رانش", "No steering": "بدون هدایت", "Windup": "انباشت",
    "With guard": "مهار انباشت", "Sideways position (m)": "موقعیت افقی (متر)",
    "Sideways thrust (kN)": "رانش افقی (کیلونیوتن)",
    "Phosphor": "پوشش فسفری", "Glass": "شیشه", "Vacuum": "خلأ", "Cathode": "کاتد",
    "Heater": "گرم‌کن", "Grid": "شبکه", "Anode": "آند", "Coils": "سیم‌پیچ‌ها",
    "Electron beam": "باریکهٔ الکترون", "Light": "نور", "Beam path": "مسیر باریکه",
    "Screen": "صفحه", "Tick": "تیک", "Half a frame": "نیم فریم", "Full frame": "یک فریم کامل",
    "Beam left on": "باریکهٔ روشن در بازگشت",
    "Feedback": "بازخورد",
    "Alice": "آلیس", "Bob": "باب", "Public": "عمومی", "Exchange": "مبادله", "Same color": "رنگ یکسان",
    "Switches": "کلیدها", "Switch box": "جعبهٔ کلید", "Programmer": "برنامه‌ریز", "Pulse": "پالس",
    "On": "روشن", "Off": "خاموش", "Cross": "تقاطع", "Turn": "پیچ", "Branch": "انشعاب",
    "State": "حالت", "Manipulator": "پردازشگر", "Updated state": "حالت تازه",
    "Updated value": "مقدار تازه", "Entire state": "کل حالت", "Value": "مقدار",
    "Address": "نشانی", "Amplitude": "دامنه", "Time (s)": "زمان (ثانیه)",
    "Head 1": "سرِ اول", "Head 2": "سرِ دوم", "In": "ورودی", "Out": "خروجی",
    "Voltage (V)": "ولتاژ (ولت)", "Current (mA)": "جریان (میلی‌آمپر)",
    "Center": "مرکز", "Eye": "چشم", "Flip-flop": "فلیپ‌فلاپ",
    "Program": "برنامه", "Decoder": "رمزگشا", "address": "نشانی",
    "instruction": "دستور", "Data": "داده", "+1 or −1": "یک واحد ±", "byte": "بایت",
    "Jump target and control": "مقصد و کنترل پرش", "write": "نوشتن",
    "new byte": "بایت تازه", "Forward or backward?": "جلو یا عقب؟", "Zero?": "صفر؟",
    "Tuning": "تنظیم", "Detection": "آشکارسازی", "D latch": "لچ D",
    "Song": "آهنگ", "Time (ms)": "زمان (میلی‌ثانیه)", "Pixel": "پیکسل",
    "Input": "ورودی", "Output": "خروجی", "Control": "کنترل",
    "Frequency (Hz)": "فرکانس (هرتز)", "High-pass": "بالاگذر", "Low-pass": "پایین‌گذر",
    "Earth": "زمین", "Moon": "ماه", "Rocket": "موشک", "Landing": "فرود",
    "Adding up cycles": "جمع تعداد چرخه‌ها", "Time × current frequency": "زمان × فرکانس لحظه‌ای",
    "Detector": "آشکارساز", "Base resistor": "مقاومت بیس", "Brighter": "روشن‌تر",
    "Darker": "تیره‌تر", "Root": "ریشه", "Clock": "کلاک", "Enable": "فعال‌سازی",
    "Idle": "بیکار", "Inverted 2 Hz": "۲ هرتز وارونه", "Start": "آغاز",
    "P · height": "ارتفاع با P", "PD from 5 s": "PD از ثانیهٔ ۵", "PID from 5 s": "PID از ثانیهٔ ۵",
    "Browser": "مرورگر", "Client": "کارخواه", "Protocol": "پروتکل", "Server": "سرور",
    "Website": "وب‌سایت", "Limited world": "دنیای محدود", "Free world": "دنیای آزاد",
    "Mechanical input": "ورودی مکانیکی", "Electrical input": "ورودی الکتریکی",
    "Electrical output": "خروجی الکتریکی", "Tuned circuit": "مدار تنظیم‌شده",
    "AC amplifier": "تقویت‌کنندهٔ AC", "Speaker": "بلندگو", "Forward (V)": "مستقیم (ولت)",
    "Reversed (V)": "معکوس (ولت)", "Bridge (V)": "پل (ولت)", "Cycles": "تعداد چرخه‌ها",
    "Object": "جسم", "Image": "تصویر", "Sawtooth · 3 Hz": "دندانه‌اره‌ای · ۳ هرتز",
    "Sine · 5 Hz": "سینوسی · ۵ هرتز", "Sine · 3 Hz": "سینوسی · ۳ هرتز",
    "Without (V)": "بدون خازن (ولت)", "With 47 µF (V)": "با خازن ۴۷ میکروفارادی (ولت)",
    "Square · 3 Hz": "مربعی · ۳ هرتز", "Switch": "کلید", "Voice": "صدا",
    "Sound": "صوت", "Amplifier": "تقویت‌کننده", "Hard gate": "گیت آستانه‌ای",
    "Sigmoid": "سیگموید", "Input sum − threshold": "مجموع ورودی‌ها − آستانه",
    "Triangle · 3 Hz": "مثلثی · ۳ هرتز", "Wavelength (nm)": "طول موج (نانومتر)",
    "Antenna (mV)": "آنتن (میلی‌ولت)", "Tuned (mA)": "تنظیم (میلی‌آمپر)",
    "Detuned (mA)": "خارج از تنظیم (میلی‌آمپر)", "Free": "آزاد", "Low": "پایین",
    "High": "بالا", "Conflict": "تداخل",
}

SVG = "{http://www.w3.org/2000/svg}"
HREF = "{http://www.w3.org/1999/xlink}href"
ET.register_namespace("", SVG[1:-1])
ET.register_namespace("xlink", HREF[1:-5])
FONT = ROOT / "fonts/Vazirmatn-Bold.ttf"
font = TTFont(FONT)
shaper = hb.Font(hb.Face(FONT.read_bytes()))


def shape(text):
    # Labels have only isolated Latin identifiers and unsigned integer runs.
    x = 0
    glyphs = []
    for run in reversed(re.split(r"([A-Z]+|[۰-۹]+)", text)):
        if not run:
            continue
        buf = hb.Buffer()
        buf.add_str(run)
        buf.guess_segment_properties()
        if not re.fullmatch(r"[A-Z۰-۹]+", run):
            buf.direction, buf.script, buf.language = "rtl", "Arab", "fa"
        hb.shape(shaper, buf)
        for info, pos in zip(buf.glyph_infos, buf.glyph_positions, strict=True):
            assert info.codepoint, text
            glyphs.append((info.codepoint, x + pos.x_offset, pos.y_offset))
            x += pos.x_advance
    return glyphs, x


def localize(path, dest):
    root = ET.parse(path).getroot()
    defs = root.find(SVG + "defs")
    new = set()
    for g in root.iter(SVG + "g"):
        label = g.get("aria-label")
        if label not in LABELS:
            continue
        x, y, scale, _ = map(float, re.findall(r"-?[\d.]+", g.get("transform")))
        mono = g[0].get(HREF).startswith("#g1-")
        size = scale * face(mono)[2]
        width = scale * sum(letter(c, mono)[0] for c in label)
        center = x + width / 2
        glyphs, advance = shape(LABELS[label])
        available = min(width + 17, 2 * min(center, float(root.get("width")) - center) - 4)
        factor = min(size * 1.06 / shaper.face.upem, available / advance)
        x = center - factor * advance / 2
        y -= .09 * size
        g.set("transform", f"translate({x:.3f} {y:.3f}) scale({factor:.7f} {-factor:.7f})")
        g.set("aria-label", LABELS[label])
        g[:] = []
        for idx, dx, dy in glyphs:
            key = f"fa{idx}"
            if idx not in new:
                pen = SVGPathPen(font.getGlyphSet())
                font.getGlyphSet()[font.getGlyphName(idx)].draw(pen)
                ET.SubElement(defs, SVG+"path", id=key, d=pen.getCommands())
                new.add(idx)
            ET.SubElement(g, SVG+"use", {HREF: "#"+key, "x": str(dx), "y": str(dy)})
    if not new:
        return False
    used = {u.get(HREF)[1:] for u in root.iter(SVG+"use")}
    defs[:] = [node for node in defs if node.get("id") in used]
    ET.indent(root, space="  ")
    dest.write_text(ET.tostring(root, encoding="unicode") + "\n")
    return True


if __name__ == "__main__":
    fa = ASSETS.parent / "fa"
    (fa / "assets").mkdir(parents=True, exist_ok=True)
    names = [p.name for p in sorted(ASSETS.glob("*.svg")) if localize(p, fa/"assets"/p.name)]
    (fa / "localized.json").write_text(json.dumps(names, indent=2) + "\n")
    print(f"Re-lettered {len(names)} illustrations in Persian")
