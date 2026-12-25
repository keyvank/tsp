const one = selector => document.querySelector(selector);
const fa = document.documentElement.lang === "fa";
const theme = document.createElement("select");
const palette = document.createElement("label");
palette.className = "palette";
palette.append(fa ? "رنگ صفحه" : "Theme", theme);
const themes = [
  ["system", "System", "طبق سیستم"], ["light", "Light", "روشن"],
  ["rust", "Rust", "آجری"], ["coal", "Coal", "زغالی"],
  ["navy", "Navy", "سرمه‌ای"], ["ayu", "Ayu", "آیو"]
];
for (const [value, en, persian] of themes) theme.add(new Option(fa ? persian : en, value));
one("nav .quick").after(palette);
const darkMode = matchMedia("(prefers-color-scheme: dark)");
function applyTheme() {
  document.documentElement.dataset.theme = theme.value === "system"
    ? (darkMode.matches ? "navy" : "light") : theme.value;
}
try {
  const saved = localStorage.getItem("tsp-theme");
  if (themes.some(([id]) => id === saved)) theme.value = saved;
} catch { /* File readers may disable storage. */ }
applyTheme();
darkMode.addEventListener("change", applyTheme);
theme.onchange = () => {
  applyTheme();
  try { localStorage.setItem("tsp-theme", theme.value); } catch { /* Session only. */ }
};
const language = one("#language");
function alternate() {
  // Keep old bookmarks working after the two moves to Reading further.
  if (["#support", "#if-you-are-nerd-enough-to-write-an-os-yourself"].includes(location.hash)
      && !document.getElementById(location.hash.slice(1))) {
    location.replace("7-reading.html" + location.hash);
    return;
  }
  // Both editions use the same section identifiers.
  language.hash = location.hash;
}
window.addEventListener("hashchange", alternate);
alternate();
const menu = one("#contents");
function contents(open) {
  document.body.classList.toggle("open", open);
  menu.setAttribute("aria-expanded", String(open));
}
menu.onclick = () => contents(!document.body.classList.contains("open"));
one("nav").addEventListener("click", event => {
  if (event.target.closest("a")) contents(false);
});
one("main").addEventListener("click", () => contents(false));
for (const code of document.querySelectorAll("pre code")) {
  const button = document.createElement("button");
  button.className = "copy";
  button.textContent = fa ? "کپی" : "Copy";
  button.onclick = async () => {
    try {
      await navigator.clipboard.writeText(code.textContent);
      button.textContent = fa ? "کپی شد" : "Copied";
    } catch {
      window.getSelection().selectAllChildren(code);
      button.textContent = fa ? "انتخاب شد" : "Selected";
    }
    setTimeout(() => {button.textContent = fa ? "کپی" : "Copy";}, 1600);
  };
  const bar = document.createElement("div");
  bar.className = "code-tools" + (code.dataset.lang ? "" : " output");
  bar.textContent = code.dataset.lang || (fa ? "مثال" : "Example");
  bar.append(button);
  code.parentElement.before(bar);
}
const dialog = one("dialog");
const input = one("input");
const results = one("#results");
// Only teaching figures participate. Retain the original image, caption and
// language in the document and let the native dialog restore keyboard focus.
const viewer = document.createElement("dialog");
viewer.className = "lightbox";
viewer.setAttribute("aria-labelledby", "plate-title");
viewer.innerHTML = `<div class="controls"><strong id="plate-title"></strong>
  <button class="smaller" aria-label="${fa ? "کوچک‌تر" : "Zoom out"}">−</button>
  <button class="fit">${fa ? "تمام شکل" : "Fit"}</button>
  <button class="larger" aria-label="${fa ? "بزرگ‌تر" : "Zoom in"}">+</button>
  <button class="close" autofocus>${fa ? "بستن" : "Close"}</button></div>
  <div class="canvas" tabindex="0"></div><div class="legend"></div>`;
document.body.append(viewer);
const canvas = viewer.querySelector(".canvas");
const large = new Image();
let zoom = 1;
function magnify(factor) {
  const cx = (canvas.scrollLeft + canvas.clientWidth/2) / canvas.scrollWidth;
  const cy = (canvas.scrollTop + canvas.clientHeight/2) / canvas.scrollHeight;
  zoom = Math.min(5, Math.max(1, factor));
  large.style.width = `${zoom * 100}%`;
  large.style.maxHeight = zoom === 1 ? "" : "none";
  canvas.scrollLeft = cx * canvas.scrollWidth - canvas.clientWidth/2;
  canvas.scrollTop = cy * canvas.scrollHeight - canvas.clientHeight/2;
  viewer.querySelector(".smaller").disabled = zoom === 1;
  viewer.querySelector(".larger").disabled = zoom === 5;
}
viewer.querySelector(".larger").onclick = () => magnify(zoom + 1);
viewer.querySelector(".smaller").onclick = () => magnify(zoom - 1);
viewer.querySelector(".fit").onclick = () => magnify(1);
viewer.querySelector(".close").onclick = () => viewer.close();
for (const figure of document.querySelectorAll("figure[data-plate]")) {
  const img = figure.querySelector("img");
  const caption = figure.querySelector("figcaption");
  const title = caption.querySelector("b").textContent;
  const open = document.createElement("button");
  open.className = "plate-open";
  open.setAttribute("aria-haspopup", "dialog");
  open.setAttribute("aria-label", (fa ? "بزرگ‌نمایی " : "Enlarge ") + title + ": " + img.alt);
  img.before(open);
  open.append(img);
  open.onclick = () => {
    large.src = img.src;
    large.alt = img.alt;
    canvas.replaceChildren(large);
    viewer.querySelector("strong").textContent = title;
    viewer.querySelector(".legend").textContent = caption.textContent.slice(title.length);
    viewer.showModal();
    magnify(1);
  };
}
function searchable(text) {
  text = text.toLowerCase();
  if (!fa) return text;
  return text.replace(/[يى]/g, "ی").replace(/ك/g, "ک")
    .replace(/[۰-۹٠-٩]/g, c => String(c.charCodeAt(0) & 15))
    .replace(/[\u064B-\u065F\u0670]/g, "").replace(/[\s\u200C]+/g, " ");
}
function search() {
  if (!Array.isArray(window.bookSearchIndex)) return;
  results.replaceChildren();
  const term = searchable(input.value).trim();
  if (!term) return;
  for (const [url, chapter, label, text] of window.bookSearchIndex) {
    const i = searchable(text).indexOf(term);
    if (i < 0) continue;
    if (results.children.length === 30) {
      const notice = document.createElement("p");
      notice.textContent = fa ? "۳۰ بخش اول را می‌بینید. برای محدود کردن نتایج، عبارت دقیق‌تری بنویسید." :
        "Showing the first 30 sections. Type more to narrow the results.";
      results.append(notice);
      break;
    }
    const link = document.createElement("a");
    link.href = url;
    link.textContent = `${chapter}  /  ${label}`;
    const snippet = document.createElement("small");
    snippet.textContent = (i > 38 ? "…" : "") + text.slice(Math.max(i-38, 0), i+85) + "…";
    link.append(snippet);
    link.onclick = () => dialog.close();
    results.append(link);
  }
  if (!results.children.length) results.textContent = fa ? "بخشی پیدا نشد." : "No matching sections.";
}
input.oninput = search;
input.onkeydown = event => {
  if (event.key === "Enter" && !event.isComposing) {
    event.preventDefault();
    if (Array.isArray(window.bookSearchIndex)) results.querySelector("a")?.click();
  }
};
one("#find").onclick = () => {
  contents(false);
  if (!Array.isArray(window.bookSearchIndex) && !one("script[src='search.js']")) {
    results.textContent = fa ? "در حال بارگذاری نمایهٔ جست‌وجو…" : "Loading search index…";
    const data = document.createElement("script");
    data.src = "search.js";
    function unavailable() {
      results.textContent = fa ? "نمایه در دسترس نیست. جست‌وجو را دوباره باز کنید یا به فهرست بروید:" :
        "Search index unavailable. Reopen Search to retry, or browse the book:";
      const link = document.createElement("a");
      link.href = "toc.html";
      link.textContent = fa ? "فهرست کامل" : "Full contents";
      results.append(link);
      data.remove();
    }
    data.onerror = unavailable;
    data.onload = () => Array.isArray(window.bookSearchIndex) ? search() : unavailable();
    document.head.append(data);
  }
  dialog.showModal();
  input.select();
};
document.addEventListener("keydown", event => {
  if (event.key === "Escape") contents(false);
  if (event.key === "/" && !dialog.open && !viewer.open && !event.ctrlKey && !event.metaKey) {
    event.preventDefault();
    one("#find").click();
  }
});
function selectSection() {
  let current = null;
  for (const section of document.querySelectorAll("main h2, main h3")) {
    if (section.getBoundingClientRect().top > 120) break;
    current = section.id;
  }
  for (const link of document.querySelectorAll("nav details[open] > a")) {
    const active = decodeURIComponent(link.hash) === "#" + current;
    link.classList.toggle("current", active);
    if (active) link.setAttribute("aria-current", "location");
    else link.removeAttribute("aria-current");
  }
}
window.addEventListener("scroll", selectSection, {passive: true});
selectSection();
