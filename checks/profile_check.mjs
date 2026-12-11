// Live check of the public profile, run anonymously (no GitHub token), so it sees what a recruiter sees.
// Usage: node checks/profile_check.mjs [checks/profile_checks.json] [ID ...]
// Writes a Markdown table to stdout (and to $GITHUB_STEP_SUMMARY when set) and results to checks/out/results.json.
import { readFileSync, writeFileSync, mkdirSync, appendFileSync } from "node:fs";
import { execFileSync } from "node:child_process";

const file = process.argv[2] && process.argv[2].endsWith(".json") ? process.argv[2] : "checks/profile_checks.json";
const only = process.argv.slice(2).filter((a) => !a.endsWith(".json"));
const cfg = JSON.parse(readFileSync(file, "utf8"));
const OWNER = cfg.owner;
const UA = { "user-agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 14_6) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36 profile-check/1.0", accept: "text/html,application/xhtml+xml,application/json;q=0.9,*/*;q=0.8", "accept-language": "en" };
const cache = new Map();

async function get(url, opts = {}) {
  const key = url + (opts.redirect || "");
  if (cache.has(key)) return cache.get(key);
  let r;
  try {
    const res = await fetch(url, { headers: UA, redirect: opts.redirect || "follow", signal: AbortSignal.timeout(20000) });
    const buf = Buffer.from(await res.arrayBuffer());
    r = { status: res.status, url: res.url, location: res.headers.get("location"), buf, text: buf.toString("utf8") };
  } catch (e) {
    r = { status: 0, error: String(e.cause?.code || e.message), text: "", buf: Buffer.alloc(0) };
  }
  cache.set(key, r);
  return r;
}
const api = (path) => get(`https://api.github.com${path}`);
const json = (r) => { try { return JSON.parse(r.text); } catch { return null; } };

function pdfText(buf) {
  writeFileSync("/tmp/pc.pdf", buf);
  const text = execFileSync("pdftotext", ["-layout", "/tmp/pc.pdf", "-"]).toString();
  const info = execFileSync("pdfinfo", ["/tmp/pc.pdf"]).toString();
  return { text, pages: Number((info.match(/Pages:\s+(\d+)/) || [])[1]) };
}
const strip = (html) => html.replace(/<script[\s\S]*?<\/script>|<style[\s\S]*?<\/style>/g, " ").replace(/<[^>]+>/g, " ").replace(/&amp;/g, "&").replace(/&nbsp;/g, " ").replace(/\s+/g, " ");

const run = {
  async repo_public(c) {
    const r = await api(`/repos/${OWNER}/${c.repo}`);
    return r.status === 200 ? [true, "public"] : [false, `not visible anonymously (HTTP ${r.status})`];
  },
  async repo_hidden(c) {
    const r = await api(`/repos/${OWNER}/${c.repo}`);
    return r.status === 404 ? [true, "private or deleted"] : [false, r.status === 200 ? "still public" : `HTTP ${r.status}`];
  },
  async repo_hidden_or_archived(c) {
    const r = await api(`/repos/${OWNER}/${c.repo}`);
    if (r.status === 404) return [true, "private or deleted"];
    const j = json(r);
    return j?.archived ? [true, "public and archived"] : [false, "public and not archived"];
  },
  async gh_user(c) {
    const j = json(await api(`/users/${OWNER}`)) || {};
    const v = j[c.field] ?? "";
    const ok = c.equals ? v === c.equals : c.contains ? v.includes(c.contains) : new RegExp(c.matches).test(v);
    return [ok, `${c.field} = "${v}"`];
  },
  async gh_pins(c) {
    const r = await get(`https://github.com/${OWNER}`);
    const pinned = [...r.text.matchAll(/pinned-item-list-item[\s\S]*?href="\/[^/]+\/([^"]+)"/g)].map((m) => m[1]);
    const missing = c.repos.filter((x) => !pinned.includes(x));
    return [missing.length === 0, missing.length ? `missing: ${missing.join(", ")}; pinned now: ${pinned.join(", ") || "none"}` : `pinned: ${pinned.join(", ")}`];
  },
  async repo_about(c) {
    const r = await api(`/repos/${OWNER}/${c.repo}`);
    if (r.status !== 200) return [false, `repo not public (HTTP ${r.status}), cannot read About`];
    const j = json(r); const d = j.description || ""; const errs = [];
    if (c.description_contains && !d.toLowerCase().includes(c.description_contains.toLowerCase())) errs.push(`description lacks "${c.description_contains}"`);
    if (c.description_not && d.toLowerCase().includes(c.description_not.toLowerCase())) errs.push(`description still says "${c.description_not}"`);
    if (c.homepage && (j.homepage || "").replace(/\/$/, "") !== c.homepage.replace(/\/$/, "")) errs.push(`website is "${j.homepage || ""}"`);
    return [errs.length === 0, errs.join("; ") || `"${d.slice(0, 90)}..."`];
  },
  async redirect(c) {
    const r = await get(c.url);
    if (r.status === 0) return [false, `does not load (${r.error})`];
    return [r.url === c.to, `ends at ${r.url} (HTTP ${r.status})`];
  },
  async url(c) {
    const r = await get(c.url);
    if (r.status !== 200) return [false, `HTTP ${r.status || r.error}`];
    const t = c.url.includes("github.com") ? r.text : strip(r.text) + " " + r.text;
    const miss = (c.contains || []).filter((s) => !t.includes(s));
    const bad = (c.not || []).filter((s) => new RegExp(s, "i").test(strip(r.text)));
    return [!miss.length && !bad.length, [miss.length && `missing: ${miss.join(" | ")}`, bad.length && `still contains: ${bad.join(" | ")}`].filter(Boolean).join("; ") || "OK"];
  },
  async pdf(c) {
    const r = await get(c.url);
    if (r.status !== 200) return [false, `HTTP ${r.status || r.error}`];
    const { text, pages } = pdfText(r.buf);
    const flat = text.replace(/\s+/g, " ");
    const errs = [];
    if (c.pages && pages !== c.pages) errs.push(`${pages} pages`);
    for (const s of c.contains || []) if (!flat.toLowerCase().includes(s.toLowerCase())) errs.push(`missing "${s}"`);
    for (const s of c.not || []) if (new RegExp(s).test(flat)) errs.push(`contains /${s}/`);
    return [errs.length === 0, errs.join("; ") || `${pages} pages, OK`];
  },
  async url_gone(c) {
    const out = [];
    for (const u of c.urls) { const r = await get(u); out.push([u, r.status === 0 || r.status === 404 || r.status === 410, r.status || r.error]); }
    return [out.every((x) => x[1]), out.map(([u, ok, s]) => `${new URL(u).host}${new URL(u).pathname}: ${ok ? "gone" : "still answers " + s}`).join("; ")];
  },
  async same(c) {
    const vals = [];
    for (const s of c.sources) {
      const r = await get(s.url);
      if (r.status !== 200) { vals.push([s.url, `HTTP ${r.status}`]); continue; }
      const t = s.kind === "pdf" ? pdfText(r.buf).text.replace(/\s+/g, " ") : strip(r.text) + " " + r.text;
      const m = t.match(new RegExp(c.regex));
      vals.push([s.url, m ? m[1].trim() : "(not found)"]);
    }
    const distinct = new Set(vals.map((v) => v[1]));
    return [distinct.size === 1 && !distinct.has("(not found)"), vals.map(([u, v]) => `${new URL(u).host}${new URL(u).pathname.slice(0, 30)}: "${v}"`).join("; ")];
  },
  async manual() { return [null, "you confirm; I cannot see it from outside"]; },
};

const rows = [];
for (const c of cfg.checks) {
  if (only.length && !only.includes(c.id)) continue;
  let ok, note;
  try { [ok, note] = await run[c.type](c); } catch (e) { ok = false; note = `check error: ${e.message}`; }
  rows.push({ id: c.id, title: c.title, ok, note });
}
const icon = (ok) => (ok === null ? "⚪" : ok ? "🟢" : "🔴");
const md = [`Profile check, ${new Date().toISOString().slice(0, 16)} UTC: ${rows.filter((r) => r.ok).length} green, ${rows.filter((r) => r.ok === false).length} red, ${rows.filter((r) => r.ok === null).length} manual`, "",
  "| | ID | Check | Result |", "|---|---|---|---|",
  ...rows.map((r) => `| ${icon(r.ok)} | ${r.id} | ${r.title} | ${String(r.note).replace(/\|/g, "/")} |`)].join("\n");
console.log(md);
if (process.env.GITHUB_STEP_SUMMARY) appendFileSync(process.env.GITHUB_STEP_SUMMARY, md + "\n");
mkdirSync("checks/out", { recursive: true });
writeFileSync("checks/out/results.json", JSON.stringify(rows, null, 1));
