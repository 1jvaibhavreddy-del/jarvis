# IG-AND-RESEARCH.md — Instagram management & deep research for Jarvis

A god's-eye GitHub sweep of open-source projects that let Jarvis manage
Instagram and do deep research. All verified against the actual repos.
Written from research, not guesses.

**Current Jarvis state:** 4,825 skills installed (includes the 104
social-media skills). Instagram + research integrations activate once the
engine is running.

---

## 1. Instagram management — the real options

### Option A — instagrapi (Python, most powerful)
- **Repo:** `subzeroid/instagrapi` (7,312⭐)
- **What:** Python library for the Instagram private API.
- **Jarvis integration:** Jarvis runs Python via `code_interpreter` and
  `shell_exec`. `pip install instagrapi` → Jarvis can:
  - Post photos/reels/stories, comment, like, follow
  - Send Direct messages
  - Search users/hashtags, read profile + analytics
- **Caveat:** This uses Instagram's **private API**, which **violates
  Instagram's ToS** and can trigger account restrictions/bans. Use a
  dedicated/secondary account, not your main one. This is the same risk
  all third-party IG automation carries.

### Option B — social-media-skills (already installed ✅)
- **Repo:** `social-media-skills/skills` (106 skills)
- **What:** Ready-made AI-agent skills for social media — Instagram
  content, analytics, audience research, scheduling, AI image/video.
- **Jarvis integration:** **Already synced** (104 imported). Jarvis can
  run these immediately via `jarvis skill list` / `skill run`.
- **Status:** ✅ Done — no extra setup.

### Option C — Meta Ads MCP
- **Repo:** `pipeboard-co/meta-ads-mcp`
- **What:** MCP server for Meta (Facebook/Instagram) advertising.
- **Jarvis integration:** `jarvis add` it → manage IG/FB ads as a tool.
- **Caveat:** Ads-focused, needs a Meta Ads account.

### Official API note
Instagram's **official Graph API** is restricted (business accounts,
limited write actions, approval required). For full management,
`instagrapi` is the practical route — with the ToS risk above.

---

## 2. Deep research — the real options

Jarvis already has `web_search`, `http_request`, and knowledge-graph
tools. These GitHub projects extend it into genuine deep research:

| Tool | Repo | Stars | How Jarvis uses it |
|---|---|---|---|
| **gpt-researcher** | `assafelovic/gpt-researcher` | 31,365 | Autonomous multi-step research agent. Runs alongside Jarvis for full research reports on any topic. |
| **khoj** | `khoj-ai/khoj` | 38,550 | "Private AI second brain" — web + your docs Q&A. MCP-capable; deep personal research. |
| **arxiv MCP** | `blazickjp/arxiv-mcp-server` | 3,362 | MCP server for academic literature. `jarvis add` → search/read papers with citations. |
| **NotebookLM MCP** | `PleasePrompto/notebooklm-mcp` | 3,454 | MCP for NotebookLM — citation-backed answers from your knowledge base. |
| **deep-research** | `dzhng/deep-research` | 20,012 | Iterative deep-research assistant. |
| **DeepResearch** | `Alibaba-NLP/DeepResearch` | 20,242 | Tongyi's open deep-research implementation. |

### The MCP route (cleanest)
Once Jarvis is running, add research servers as tools:
```bash
jarvis add arxiv            # academic papers
# or wire gpt-researcher / khoj as a backend
```
Jarvis then uses them like any other tool — research becomes a native
capability, not a separate app.

---

## 3. How to activate (once Jarvis is running)

1. **Instagram** — `pip install instagrapi` in the Jarvis venv, then ask
   Jarvis to manage IG (with the ToS caveat). Social-media skills are
   already active.
2. **Research** — `jarvis add arxiv` (and others) to wire research MCP
   servers. gpt-researcher / khoj can run as backends.
3. **Ask naturally** — "research X deeply", "post a reel about Y",
   "summarize the latest papers on Z" — Jarvis chains the tools.

---

## Summary

| Goal | Achievable? | How |
|---|---|---|
| Manage Instagram (post, DM, analytics) | ✅ | instagrapi (Python) + 104 social skills (installed) |
| Deep research on any topic | ✅ | Jarvis tools + gpt-researcher / khoj / arxiv MCP |
| Academic paper research | ✅ | arxiv MCP server |
| Citation-backed answers | ✅ | NotebookLM MCP |

**The skills are done.** The Instagram + research MCP integrations
activate with one command each once the Jarvis engine is running on the
tablet (the Termux install).
