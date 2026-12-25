#import "style.typ": lab, finale, latin, edition
= برای مطالعهٔ بیشتر <reading-further>

#set par(leading: .89em)

اگر حس کردید درست وقتی ماجرا داشت جالب می‌شد بحث را رها کردم، چه بهتر! با این چند منبع می‌توانید از همان‌جا که ماندیم ادامه بدهید. اسم هر منبع را هم کنار پیوندش آورده‌ام تا اگر نسخهٔ چاپی کتاب دستتان است، باز هم بتوانید پیدایش کنید.

== پیش از اولین آزمایش <before-the-first-experiment>

در پیشگفتار از #link("https://openai.com/index/video-generation-models-as-world-simulators/")[گزارش پژوهشی Sora] در فوریهٔ ۲۰۲۴ و #link("https://openai.com/index/sora-is-here/")[عرضهٔ آن در دسامبر] گفته‌ام.

== محاسبه کن! · ماشینی که حافظه دارد <read-compute>

- *چه ولتاژی صفر محسوب می‌شود؟* بازه‌های ولتاژ در #link("https://computationstructures.org/notes/digitalabstraction/notes.html")[The Digital Abstraction] را با شرط‌های زمان‌بندی در #link("https://computationstructures.org/notes/sequential_logic/notes.html")[Sequential Logic] مقایسه کنید. برای تفاوت هم‌بستگی معمولی با آزمون بِل، #link("https://www.nobelprize.org/prizes/physics/2022/popular-information/")[توضیح جایزهٔ نوبل فیزیک ۲۰۲۲] را ببینید.
- *کلیدها، حافظه و دستورها.* در درس #link("https://computationstructures.org/notes/cmos/notes.html")[Computation Structures] دانشگاه MIT به ولتاژها و تأخیرهایی هم می‌پردازند که ما از آن‌ها چشم پوشیدیم. درس‌نامه را از بخش CMOS تا منطق ترتیبی دنبال کنید. برای آشنایی با اولین ترانزیستور هم سری به صفحهٔ #link("https://www.nobelprize.org/prizes/physics/1956/summary/")[جایزهٔ نوبل فیزیک ۱۹۵۶] بزنید.
- *نرم‌افزار.* #link("https://www.brainfuck.org/brainfuck.html")[راهنمای مرجع Brainfuck] نوشتهٔ Daniel Cristofani و کتاب #link("https://pages.cs.wisc.edu/~remzi/OSTEP/")[Operating Systems: Three Easy Pieces] نوشتهٔ زوج Arpaci-Dusseau، به‌ویژه بخش‌های مربوط به مجازی‌سازی CPU و فضاهای نشانی.
- *ماشین‌های دیگر.* مقالهٔ #link("https://homes.cs.washington.edu/~armin/ACM_TECS_2013.pdf")[Survey of Stochastic Computing] نوشتهٔ Alaghi و Hayes. برای ماجرای پاکت‌ها و کلیدها، دو مقالهٔ Mermin را بخوانید: #link("https://doi.org/10.1119/1.12594")[Bringing home the atomic world: Quantum mysteries for anybody] و #link("https://arxiv.org/abs/quant-ph/0207118")[From Cbits to Qbits].

=== چطور سیستم‌عامل خودمان را بنویسیم؟ <if-you-are-nerd-enough-to-write-an-os-yourself>

یکی از جذاب‌ترین راه‌ها برای سر درآوردن از کار یک CPU امروزی این است که سیستم‌عامل کوچکی برایش بنویسید. متأسفانه نوشتن سیستم‌عامل برای پردازندهٔ پرکاربردی مثل x86-64 ریزه‌کاری‌های زیادی دارد که لزوماً به درد کتابی مثل این نمی‌خورد. جداً توصیه می‌کنم خودتان یک سیستم‌عامل ساده بنویسید! این هم یک نقشهٔ راه خوب برای چنین پروژه‌ای:

- دربارهٔ کامپایلرهای متقاطع (cross-compiler) بخوانید و سعی کنید یک کامپایلر C راه بیندازید که برای پردازندهٔ شما کد تولید کند.
- یک بارگذار اولیه (bootloader) بنویسید که بتواند چیزی روی صفحه چاپ کند.
- کاری کنید برنامهٔ دومی را بارگذاری کند و به آن بپرد. حالا سعی کنید در برنامهٔ دوم به وقفهٔ صفحه‌کلید رسیدگی کنید.
- دو برنامه بنویسید؛ یکی مدام `A` چاپ کند و دیگری مدام `B`. با وقفهٔ زمان‌سنج بین این دو برنامه جابه‌جا شوید. یک‌وقت با گذاشتن یک `B` در برنامهٔ اول تقلب نکنید!
- برای هر برنامه یک شمارنده بگذارید و به هر دو شمارنده نشانی مجازی یکسانی بدهید. ببینید می‌توانند مستقل از هم بشمارند یا نه.

== بشنو! · یک اتاق در قالب فهرستی از اعداد <read-hear>

- *دستگاه‌های اولیه.* #link("https://patents.google.com/patent/US200521A/en")[سند ثبت اختراع فونوگراف] به نام Edison و #link("https://patents.google.com/patent/US174465A/en")[Improvement in Telegraphy] به نام Bell. برای اینکه ببینید آن سر سیم چه خبر است، #link("https://www.nidcd.nih.gov/health/how-do-we-hear")[How Do We Hear?] را در وب‌سایت NIDCD بخوانید.
- *موسیقی.* پژوهش Smit و همکارانش دربارهٔ #link("https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0269597")[موسیقی ماژور و مینور در فرهنگ‌های مختلف]. آهنگ زنگ با نُت‌های نقطه‌دار و آن گویش جمع‌وجور MML، هر دو نمونه‌هایی‌اند که برای همین سینتی‌سایزر نوشته شده‌اند.
- *سیگنال‌ها.* فصل‌های ۳، ۶، ۸ و ۱۲ کتاب #link("https://www.dspguide.com/")[The Scientist and Engineer's Guide to Digital Signal Processing] نوشتهٔ Steven W. Smith. برای اینکه ببینید عدم قطعیت چه فرقی با سودمندی دارد، مقالهٔ #link("https://doi.org/10.1002/j.1538-7305.1948.tb01338.x")[A Mathematical Theory of Communication] نوشتهٔ Shannon را بخوانید. برای ماجرای سیم پاره هم بروید سراغ مقالهٔ #link("https://doi.org/10.1002/j.1538-7305.1950.tb00463.x")[Error Detecting and Error Correcting Codes] نوشتهٔ Hamming.

== ببین! · تصویری که پشت عددهاست <read-see>

- *آنچه از تصویرمان جا مانده.* دو دایره‌مان را با #link("https://science.nasa.gov/moon/moon-phases/")[شکل ماه در شب‌های مختلف] در وب‌سایت ناسا مقایسه کنید. برای تفاوت زاویهٔ تابش نور با زاویهٔ دید ما به سطح، بخش #link("https://pbr-book.org/4ed/Reflection_Models/Diffuse_Reflection")[Diffuse Reflection] از کتاب Physically Based Rendering را ببینید.
- *ثبت نور.* مطلب موزهٔ ملی علوم و رسانه دربارهٔ #link("https://www.scienceandmediamuseum.org.uk/objects-and-stories/history-colour-photography")[عکاسی رنگی]، #link("https://www.nist.gov/news-events/news/2007/05/fiftieth-anniversary-first-digital-image-marked")[مطلب NIST دربارهٔ اسکنر Kirsch] و #link("https://www.nobelprize.org/prizes/physics/2009/popular-information/")[معرفی CCD در نوبل فیزیک ۲۰۰۹]. برای رسم نمودار حساسیت سلول‌های مخروطی چشم، داده‌های پایهٔ Stockman و Sharpe را برای میدان دید ۲ درجه، با فاصلهٔ ۵ نانومتر بین طول موج‌ها، از #link("https://github.com/colour-science/colour/blob/develop/colour/colorimetry/datasets/cmfs.py")[Colour] گرفته‌ایم.
- *رسم نور.* #link("https://netpbm.sourceforge.net/doc/ppm.html")[مشخصات قالب PPM در Netpbm]، #link("https://raytracing.github.io/books/RayTracingInOneWeekend.html")[Ray Tracing in One Weekend]، #link("https://pbr-book.org/4ed/")[Physically Based Rendering] و #link("https://learnopengl.com/Getting-started/Coordinate-Systems")[LearnOpenGL: Coordinate Systems]. روش تقسیم پرسپکتیو در منبع آخر را با روش کارمان در هر دو پیاده‌سازی دوربین مقایسه کنید.

- *کارت‌پستال.* فایل ما را با پیوست‌های A و F از #link("https://www.w3.org/Graphics/JPEG/itu-t81.pdf")[استاندارد JPEG، توصیه‌نامهٔ T.81 اتحادیهٔ بین‌المللی مخابرات] مقایسه کنید. برای آن کد کوچکی که به‌جای کدگذار آنتروپی JPEG به کار بردیم، مقالهٔ Peter Elias با عنوان #link("https://doi.org/10.1109/TIT.1975.1055349")[Universal codeword sets and representations of the integers] را ببینید.

- *قوری یوتا.* ده فهرست فایل خودمان را با #link("https://github.com/freeglut/freeglut/blob/9306405d405e77b978e067a46b193ce524b1d6fe/src/fg_teapot_data.h")[نقطه‌های کنترل FreeGLUT] مقایسه کنید. کدام قسمت را به مدل نیوئل اضافه کرده‌اند؟

== فکر کن! · به دنبال گرادیان <read-think>

- *مغزها و گیت‌ها.* #link("https://www.nobelprize.org/prizes/medicine/1906/summary/")[Golgi و Ramón y Cajal، برندگان نوبل پزشکی ۱۹۰۶] و #link("https://doi.org/10.1007/BF02551274")[مقالهٔ Cybenko دربارهٔ تقریب با توابع سیگموید].
- *کد و مدل‌ها.* کتابخانهٔ #link("https://github.com/karpathy/micrograd")[micrograd] کار Andrej Karpathy است و کد `Value` را از آن گرفته‌ایم (متن مجوز MIT را کنار کد آورده‌ام). #link("https://numpy.org/doc/stable/user/basics.broadcasting.html")[قواعد پخش آرایه‌ها در NumPy]، مقالهٔ #link("https://arxiv.org/abs/1706.03762")[Attention Is All You Need] نوشتهٔ Vaswani و همکارانش و #link("https://github.com/openai/gpt-2/blob/master/src/model.py")[کد مدل GPT-2] را هم ببینید. در رمزگشای کوچکمان ترتیب نرمال‌سازی‌ها و اتصال‌های میان‌بُر را از GPT-2 وام گرفته‌ایم، اما ابعاد مدل، واژگان و ساده‌سازی‌ها را متناسب با آزمایش خودمان انتخاب کرده‌ایم.
- *چشم و فیلتر.* مسیر نور را در #link("https://www.nei.nih.gov/learn-about-eye-health/healthy-vision/how-eyes-work")[شرح کار چشم] از مؤسسهٔ ملی چشم آمریکا دنبال کنید. #link("https://www.nobelprize.org/prizes/medicine/1981/press-release/")[گزارش نوبل از کار هوبل و ویزل] را با #link("https://cs231n.github.io/convolutional-networks/")[یادداشت‌های استنفورد دربارهٔ شبکه‌های کانولوشنی] مقایسه کنید. کدام جزئیات را خودمان در سیم‌کشی گذاشتیم؟

== اعتماد کن! · چه چیزهایی را خودم می‌توانم بررسی کنم؟ <read-trust>

- *ریاضیات.* مباحث رمزگذاری، امضا و احراز هویت در کتاب #link("https://crypto.stanford.edu/~dabo/cryptobook/")[A Graduate Course in Applied Cryptography] نوشتهٔ Boneh و Shoup. ثابت‌های منحنی را از #link("https://www.secg.org/sec2-v2.pdf")[بخش ۲.۴.۱ سند SEC 2] گرفته‌ایم. نامه را با #link("https://bips.dev/340/")[BIP 340] مقایسه کنید.
- *پول.* مقالهٔ #link("https://bitcoin.org/bitcoin.pdf")[Bitcoin: A Peer-to-Peer Electronic Cash System] نوشتهٔ Nakamoto، به‌ویژه بخش‌های ۲ تا ۶ و بخش ۱۰؛ #link("https://eips.ethereum.org/EIPS/eip-7503")[EIP-7503]. برآورد مصرف برق در سال ۲۰۲۲ را از #link("https://www.jbs.cam.ac.uk/2023/bitcoin-electricity-consumption/")[گزارش سال ۲۰۲۳ دانشگاه کمبریج دربارهٔ بازنگری در روش محاسبه] گرفته‌ام.
- *اثبات و حریم خصوصی.* #link("https://vitalik.eth.limo/general/2016/12/10/qap.html")[Quadratic Arithmetic Programs] نوشتهٔ Buterin و #link("https://www.cs.au.dk/~ivan/Sigma.pdf")[مقالهٔ Damgård دربارهٔ پروتکل‌های سیگما]. برای اینکه ببینید حتی پس از رمزگذاری هم چه اطلاعاتی ممکن است آشکار بماند، #link("https://www.rfc-editor.org/rfc/rfc8446.html#appendix-E.3")[پیوست E.3 از TLS 1.3] را بخوانید.

- *پاکت‌ها.* مقالهٔ #link("https://doi.org/10.1145/359168.359176")[How to share a secret] نوشتهٔ آدی شامیر (۱۹۷۹). کل مقاله دو صفحه است! قاعدهٔ کلی را با هفت دوست و آستانهٔ چهار نفر امتحان کنید.

== پرواز کن! · شبیه‌سازی را چطور محک بزنیم؟ <read-fly>

- *حرکت و الکترونیک.* کتاب University Physics از OpenStax، #link("https://openstax.org/books/university-physics-volume-1/pages/13-4-satellite-orbits-and-energy")[جلد اول، مبحث مدار ماهواره‌ها و انرژی] و #link("https://openstax.org/books/university-physics-volume-2/pages/10-5-rc-circuits")[جلد دوم، مبحث مدارهای RC]. #link("https://qucs.sourceforge.net/tech/node70.html")[توضیحات Qucs دربارهٔ ترانزیستورهای دوقطبی] را هم ببینید. مداری انتخاب کنید که آن‌قدر ساده باشد که بتوانید روی کاغذ حلش کنید. بعد جواب‌هایمان را با جوابی که به دست آوردید مقایسه کنید.
- *فرود.* دو تغییر آنی سرعتمان را با #link("https://www.nasa.gov/missions/apollo/apollo-11/50-years-ago-one-small-step-one-giant-leap/")[گزارش ناسا از فرود آپولو ۱۱ با موتور روشن] مقایسه کنید. وقتی مانور فرود شروع شد، ماه‌نشین ایگل کجا بود؟
- *بازگشت مرحلهٔ اول.* #link("https://www.nasa.gov/blogs/commercialresupply/2023/03/14/falcon-9-first-stage-lands-2/")[عکس ناسا از فرود مأموریت CRS-27] را ببینید. بعد در #link("https://www.nasa.gov/blogs/spacestation/2023/11/09/nasas-spacex-crs-29-countdown-and-ascent-milestones/")[جدول زمانی مأموریت CRS-29] سه نوبت روشن شدن موتورها را پیدا کنید. وقتی مرحلهٔ اول فرود آمد، موتور کدام مرحله هنوز روشن بود؟
- *پیدا کردن گیرنده.* نگاهی به #link("https://www.gps.gov/space-segment")[مدار ماهواره‌های GPS] بیندازید. بعد سطرهای ماتریس ژاکوبی‌مان را با سطرهای #link("https://gssc.esa.int/navipedia/index.php/Code_Based_Positioning_(SPS)")[Code Based Positioning] از آژانس فضایی اروپا مقایسه کنید. اگر ماهوارهٔ پنجمی اضافه کنید چه چیزی عوض می‌شود؟
- *بازخورد و ساخت.* #link("https://apmonitor.com/pdc/index.php/Main/ProportionalIntegralDerivative")[مطلب APMonitor دربارهٔ کنترل PID] و #link("https://www.nist.gov/additive-manufacturing")[مطلب NIST دربارهٔ ساخت افزایشی]. دستورهایی که در آزمایش ساخت کره به کار بردیم، مخصوص همان دو دستگاه خیالی خودمان‌اند.

_ویراست و اصلاحات._ این نسخه ترجمهٔ فارسیِ ویراست گسترش‌یافتهٔ کتاب در قالب Typst است (#latin[#edition]، دسامبر ۲۰۲۶). فایل‌های منبع کتاب، نام پدیدآورندگان تصویرها، یادداشت‌های راستی‌آزمایی و سامانهٔ پیگیری اشکال‌ها را در #link("https://github.com/keyvank/tsp")[github.com/keyvank/tsp] پیدا می‌کنید. برای گزارش اشتباه، عنوان بخش نشانی بهتری از شمارهٔ صفحه است.

== برای برگشتن سراغ آزمایش‌ها <project-index>

در `examples` پوشهٔ شماره‌دار را باز کنید و فایل‌هایش را کنار هم نگه دارید. بعد از `python3` اسم فایل را بنویسید. دستورها و نتایج مورد انتظار در راهنمای همان‌جاست. برای مسیرهای بلندتر #lab("projects")[پروژه‌های همراه] را باز کنید.

#table(
    columns: (15%, 39%, 46%),
    table.header([پوشه], [شروع], [آزمایش بعدی]),
    [`1`], [`counter.py`], [`cpu.py` → `13`],
    [`2`], [`music.py > music.raw`], [`save.py` → `44100 220500`],
    [`3`], [`pictures.py`], [`teapot.py` → `pot24.ppm`],
    [`4`], [`ball.py`], [`think.py` → `(14, 14, 0.033)`],
    [`5`], [`shares.py`], [`crash.py` → `(8, 5, 2)`],
    [`6`], [`orbit.py`], [`landing.py` → `0.012`],
)

=== کدام کارگاه را باز کنم؟ <workshop-index>

#lab("projects")[پروژه‌های همراه] در `keyvan.me/tsp/fa/projects.html` هستند. هر کارگاه از فایل‌های پوشهٔ شماره‌دار مربوط به خودش در جدول بالا استفاده می‌کند.

- *حلقه را چه کسی اجرا می‌کند؟* بگذارید #lab("generator")[`generate.py`] برنامه‌ای با یک نقطه بنویسد. از `interpreter.py` بخواهید اجرایش کند. حرف‌ها را بشمارید.
- *کدام دست حرف آخر را می‌زند؟* در #lab("mml-parser")[`mml.py`] یک تمپو را عوض کنید. می‌شود بدون دست زدن به ملودی، زمان را دو برابر کرد؟
- *قطب شمال کجاست؟* در #lab("globe")[`meshes.py`] دو توپ ۴۸ مثلثی را مقایسه کنید. یال‌ها را دنبال کنید.
- *می‌شود تصویری را با نویز شروع کرد؟* برنامهٔ #lab("diffusion-transformer")[`dit.py`] را اجرا کنید. همان ۶۴ تصویر اولیه را یک بار با توجه و یک بار بدون آن به برنامه بدهید.
- *کل پیام رسید؟* در #lab("local-stream")[`conversation.py`] یک درخواست را در مسیر دو جفت سوکت دنبال کنید بی‌آنکه از کامپیوترتان بیرون بروید.
- *سرعت یک درجه چقدر است؟* برنامهٔ #lab("shoulder")[`mill.py`] را اجرا کنید. پس از آزمایش دسته، دنبال سه خطای روی شانه بگردید. کدام موتور بقیه را معطل کرده است؟

#finale[
== پس‌گفتار: چطور اولین پیش‌نویس را ساختم <first-draft>

وقتی نوشتن اولین کتابم را شروع کردم، مشکل خنده‌داری داشتم. بلد بودم یک توپ بکشم. ولی اصلاً نمی‌دانستم چطور چند خط کد پایتون، یک فرمول ریاضی و عکس توپم را کنار هم توی یک صفحه بگذارم!

آخرش برای هر فصل یک فایل مارک‌داون نوشتم. این هم کل `Makefile` من در نوامبر ۲۰۲۳:

```makefile
pdf:
	pandoc --toc --output=out.pdf *.md
	pdfunite cover.pdf out.pdf tsp.pdf
	pdftotext tsp.pdf - | wc -w
	firefox tsp.pdf
```

می‌نوشتم `make pdf`. پاندوک از روی عنوان‌هایم فهرست مطالب می‌ساخت، `pdfunite` جلد را می‌گذاشت اولش و فایرفاکس کتاب را باز می‌کرد. این ویرایش را با Typst می‌سازیم. آن خطی که می‌خواستم نشانتان بدهم درست بالای فایرفاکس است.

یادتان هست چطور از توی لوله عدد می‌فرستادیم برای بلندگو؟ اینجا `pdftotext` کتاب را بدون عکس‌هایش می‌فرستد توی لوله. با آن `-` می‌گوییم متن را روی خروجی استاندارد بنویسد. آن سر لوله هم `wc -w` کلمه‌ها را می‌شمارد. پیشرفتم را این‌طوری اندازه می‌گرفتم.

پس اگر به‌جای «خیلی خیلی کوچک» می‌نوشتم «ریز»، به حساب برنامه‌ام عقب رفته بودم.
]

== حمایت و اصلاح اشتباه‌ها <support>

اگر دوست دارید از کارم حمایت کنید، می‌توانید به این نشانی اتریوم (ETH) بفرستید: \
#raw(read("../ethereum.txt").trim())

اشتباهی پیدا کردید؟ در #link("https://github.com/keyvank/tsp")[github.com/keyvank/tsp] برایم بنویسید کدام آزمایش از کدام فصل را انجام دادید و چه اتفاقی افتاد. PRهای شسته‌رفته‌تان را هم بفرستید، تعارف نکنید!
