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
  code.parentElement.append(button);
}
const dialog = one("dialog");
const input = one("input");
const results = one("#results");
function search() {
  results.replaceChildren();
  const term = input.value.toLowerCase().trim();
  if (!term || !window.bookSearchIndex) return;
  for (const [url, chapter, label, text] of window.bookSearchIndex) {
    const i = text.toLowerCase().indexOf(term);
    if (i < 0) continue;
    const link = document.createElement("a");
    link.href = url;
    link.textContent = `${chapter}  /  ${label}`;
    const snippet = document.createElement("small");
    snippet.textContent = (i > 38 ? "…" : "") + text.slice(Math.max(i-38, 0), i+85) + "…";
    link.append(snippet);
    link.onclick = () => dialog.close();
    results.append(link);
    if (results.children.length === 30) break;
  }
  if (!results.children.length) results.textContent = "No matching sections.";
}
input.oninput = search;
one("#find").onclick = () => {
  contents(false);
  if (!window.bookSearchIndex && !one("script[src='search.js']")) {
    const data = document.createElement("script");
    data.src = "search.js";
    data.onload = search;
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
  for (const section of document.querySelectorAll("main h2")) {
    if (section.getBoundingClientRect().top > 120) break;
    current = section.id;
  }
  for (const link of document.querySelectorAll("nav details[open] > a")) {
    link.classList.toggle("current", link.hash === "#" + current);
  }
}
window.addEventListener("scroll", selectSection, {passive: true});
selectSection();
