# BROWSING-TOOLS.md — powerful browsing for Jarvis

Browsing/web-automation tools that **increase Jarvis's web power**. Each is
open-source, verified, and documented with honest install + use notes.

---

## 1. Obscura — headless browser for AI agents

**Repo:** `h4ckf0r0day/obscura` (Apache-2.0) · the open-source
**headless browser for AI agents and web scraping**, built in Rust.

**What it adds:**
- **Real JavaScript via V8** — runs pages properly (not a fake scraper)
- **Chrome DevTools Protocol** — drop-in replacement for headless
  Chrome with **Puppeteer and Playwright**
- **Stealth mode** (`--stealth`) — anti-detection + **3,520 domains
  blocked** (analytics, ads, telemetry, fingerprinting)
- **Screenshots, screencast, PDF export** — native rendering, no
  Chromium needed
- **MCP server** — exposes browser-automation tools to AI agents
- **~30 MB memory per instance**, ~85 ms page loads, fast startup
- **Built-in SSRF protection** — blocks private/internal IPs by default

**Install (Linux x86_64):**
```bash
curl -LO https://github.com/h4ckf0r0day/obscura/releases/latest/download/obscura-x86_64-linux.tar.gz
tar -xzf obscura-x86_64-linux.tar.gz
./obscura --version
```
**Build from source:** `git clone https://github.com/h4ckf0r0day/obscura.git`
(requires Rust 1.75+).

**Use:**
```bash
# CDP server (for Puppeteer/Playwright / Jarvis)
obscura serve --port 9222 --stealth

# Fetch a page
obscura fetch https://example.com --dump text

# Screenshot
obscura screenshot https://example.com out.png
```

**From Jarvis:** Jarvis can run Obscura via `shell_exec` or connect to
it via MCP (`jarvis add obscura`) — giving Jarvis a real, stealthy
browser to browse, scrape, screenshot, and automate pages.

**Honest note:** Obscura runs **untrusted page JavaScript in-process**.
It's hardened, but for adversarial/untrusted input at scale, run it
under OS-level isolation (container/VM). Stealth mode is a
**privacy-first, anti-fingerprinting** design — it's not for evading
platforms to do something abusive.

---

## 2. Playwright — cross-browser automation

**Repo:** `microsoft/playwright` (Apache-2.0) · the standard
**cross-browser automation** library (Chromium, Firefox, WebKit).

**What it adds:** full browser control — click, type, screenshot,
scrape, automate any web flow, across multiple browser engines.

**Install:**
```bash
~/jarvis-venv/bin/pip install playwright
~/jarvis-venv/bin/playwright install chromium
```
**From Jarvis:** Jarvis runs Playwright via `code_interpreter` — it can
drive real browsers to fill forms, click, scrape, and automate flows.

---

## 3. Selenium — classic browser automation

**Repo:** `SeleniumHQ/selenium` (Apache-2.0) · the long-standing
**browser automation** framework.

**What it adds:** reliable, widely-supported browser control for
automating existing web apps.

**Install:**
```bash
~/jarvis-venv/bin/pip install selenium
```

---

## How Jarvis uses these

| Tool | How Jarvis uses it |
|---|---|
| **Obscura** | `shell_exec` / MCP — stealthy browsing, scraping, screenshots |
| **Playwright** | `code_interpreter` — cross-browser automation |
| **Selenium** | `code_interpreter` — browser automation |

Jarvis can **install and run** any of these on your request, with its
confirmation gate for anything that browses the network.

## Honest scope
- These give Jarvis **real browser power** — browse, scrape, automate.
- **Obscura** is the lightest + stealthiest; **Playwright** is the most
  full-featured cross-browser option.
- Use them responsibly — respect sites' terms, don't scrape
  aggressively, and don't use stealth to evade platforms for abusive
  purposes.
