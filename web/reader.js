const one = selector => document.querySelector(selector);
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
  button.textContent = "Copy";
  button.onclick = async () => {
    try {
      await navigator.clipboard.writeText(code.textContent);
      button.textContent = "Copied";
    } catch {
      window.getSelection().selectAllChildren(code);
      button.textContent = "Selected";
    }
    setTimeout(() => {button.textContent = "Copy";}, 1600);
  };
  const bar = document.createElement("div");
  bar.className = "code-tools" + (code.dataset.lang ? "" : " output");
  bar.textContent = code.dataset.lang || "Example";
  bar.append(button);
  code.parentElement.before(bar);
}
const dialog = one("dialog");
const input = one("input");
const results = one("#results");
function search() {
  if (!Array.isArray(window.bookSearchIndex)) return;
  results.replaceChildren();
  const term = input.value.toLowerCase().trim();
  if (!term) return;
  for (const [url, chapter, label, text] of window.bookSearchIndex) {
    const i = text.toLowerCase().indexOf(term);
    if (i < 0) continue;
    if (results.children.length === 30) {
      const notice = document.createElement("p");
      notice.textContent = "Showing the first 30 sections. Type more to narrow the results.";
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
  if (!results.children.length) results.textContent = "No matching sections.";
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
    results.textContent = "Loading search index…";
    const data = document.createElement("script");
    data.src = "search.js";
    function unavailable() {
      results.textContent = "Search index unavailable. Reopen Search to retry, or browse the book:";
      const link = document.createElement("a");
      link.href = "toc.html";
      link.textContent = "Full contents";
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
  if (event.key === "/" && !dialog.open && !event.ctrlKey && !event.metaKey) {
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
