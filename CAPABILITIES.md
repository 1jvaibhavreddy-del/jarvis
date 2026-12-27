# CAPABILITIES.md — What Jarvis can do, mapped out

Researched from the actual installed OpenJarvis 1.0.4 (CLI, tools, agents,
connectors, channels, memory, scheduler). This is the real capability map,
not marketing.

---

## 1. The core: a local, private AI brain

Jarvis runs a language model **on your own hardware** (Ollama / llama.cpp /
vLLM). Nothing is sent to a cloud unless you explicitly add an API key.

- **Engines:** Ollama (default), llama.cpp, vLLM — pick by your hardware.
- **Models:** any Ollama model (qwen3:8b recommended; 4b for low RAM,
  9b for more power).
- **Agents (reasoning styles):** `orchestrator` (full tools + memory,
  recommended), `react`, `openhands`, `native_react`, `simple` (fast chat,
  no tools).

**Potential:** a fully offline, private assistant that does not depend on
any company's API.

---

## 2. Reasoning & tool use (39 built-in tools)

Jarvis doesn't just answer — it can **act**. The orchestrator agent chains
tools to complete tasks.

| Category | Tools | What it means |
|---|---|---|
| **Web & research** | `web_search`, `http_request`, `get_weather` | Search the web, fetch pages, weather |
| **Files** | `file_read`, `file_write`, `apply_patch` | Read, write, edit files on disk |
| **Code** | `code_interpreter`, `code_interpreter_docker`, `repl`, `shell_exec`, `docker_shell_exec` | Run code, execute shell commands, Docker |
| **Memory** | `memory_search`, `memory_store`, `memory_retrieve`, `memory_manage`, `memory_index` | Remember and recall facts/documents |
| **Knowledge graph** | `kg_add_entity`, `kg_add_relation`, `kg_neighbors`, `kg_query`, `knowledge_graph` | Build a structured map of entities & relationships |
| **Data & DB** | `db_query`, `knowledge_sql`, `scan_chunks`, `retrieval` | Query databases, search indexed text |
| **GitHub** | `git_commit`, `git_diff`, `git_log`, `git_status` | Operate on git repos |
| **Media** | `pdf_extract`, `audio_transcribe`, `image_generate`, `text_to_speech` | Read PDFs, transcribe audio, generate images, speak |
| **Messaging** | `channel_send`, `channel_list`, `channel_status`, `digest_collect` | Push messages to your chat apps |
| **Math** | `calculator`, `think` | Compute, and reason step-by-step |
| **Skills** | `skill_manage` | Install/manage skills dynamically |
| **Profile** | `user_profile_manage` | Maintain your profile/preferences |

**Potential:** Jarvis can research a topic, write and run code, manage your
files, query your databases, and send you the result — all in one task.

---

## 3. Skills — 262 reusable capabilities (and growing)

A **skill** is a packaged workflow Jarvis can run. You already synced 262
from GitHub registries (hermes, clawhub, agent-skills + your own).

- **Discover / install / sync / search / run** via `jarvis skill ...`
- **Auto-sync:** new skills arrive automatically from your configured
  sources on every session.
- **Self-improvement:** `skill_manage` lets Jarvis install new skills at
  runtime; the `self-improving-loop` recipe drafts skills from its own
  failures and opens PRs for your review.

**Potential:** Jarvis learns new workflows continuously. If it can't do
something, a skill can be added (by you or by Jarvis) to teach it.

---

## 4. Memory — two layers

| Layer | What | Command | Needs |
|---|---|---|---|
| **Facts** | Durable facts extracted from your chats (preferences, goals, facts about you) | `memory list/search/trust/clear` | works now |
| **Documents** | Index your files/notes for retrieval; injected into context each turn | `memory index`, `memory stats` | needs Rust ext (installer builds it) |

- **Automatic fact extraction:** a background service extracts memorable
  facts from conversations so Jarvis learns who you are over time.
- **Context injection:** `context_from_memory = true` injects the right
  memory into each turn.

**Potential:** a personal assistant that remembers your goals, preferences,
past decisions, and your knowledge base — without re-telling it each time.

---

## 5. Data source connectors — bring your life in

Jarvis can connect to and ingest your real data sources:

- **Google:** Gmail, Google Calendar, Google Contacts, Google Drive
- **Apple:** Notes, Calendar, Contacts, Health, Music (macOS/iOS)
- **Files:** Obsidian vaults, filesystem folders, PDFs
- **Cloud:** Dropbox
- **GitHub:** GitHub notifications

`jarvis connect --list`, `jarvis connect <source>`, `jarvis research`
(auto-detect local sources and ingest them into memory).

**Potential:** Jarvis can read your inbox, calendar, notes, and docs, and
use them when you ask — "what's on my calendar today?", "summarize my
notes", "what's in my inbox?"

---

## 6. Messaging channels — talk to Jarvis from anywhere

Jarvis can **receive and send** messages on real chat platforms:

- **Telegram, Slack, Discord, WhatsApp, SMS, iMessage, Signal, Matrix,
  MS Teams**

`jarvis channel list/send/status`, `jarvis gateway` (multi-channel gateway).

**Potential:** message Jarvis on Telegram like a real assistant. It can
push morning briefings, alerts, and results to you, and take commands back.

---

## 7. Scheduler & operators — 24/7 automation

- **Scheduler:** `jarvis scheduler create "..." --type cron|interval|once
  --value "..." --agent orchestrator` — runs tasks on a schedule.
- **Operators:** pre-built automation manifests (your `morning-briefing`,
  `inbox-watch`, `self-improving-loop` recipes) — `jarvis operators
  list/install/activate/run`.

**Potential:** Jarvis runs on its own — morning briefings, inbox watching,
periodic research, self-improvement — without you initiating anything.

---

## 8. Voice — speak with it

- **STT (speech-to-text):** faster-whisper (local), OpenAI Whisper,
  Deepgram
- **TTS (text-to-speech):** kokoro (local), Cartesia, OpenAI TTS
- `jarvis digest` can play the morning digest out loud.

**Potential:** talk to Jarvis and hear it respond — fully local with
faster-whisper + kokoro.

---

## 9. Persistent agents & multi-agent

`jarvis agents` — create **persistent agents** with their own memory,
schedules, and channel bindings. Each agent can run on its own tick,
learn, and message you independently.

**Potential:** multiple specialized Jarvis agents (one for research, one
for your inbox, one for coding) each running on their own schedule.

---

## 10. Security & privacy (built-in)

- **API-key lock:** server refuses to open to the network without a key
  (`OPENJARVIS_API_KEY`) — only you can access it.
- **Input/output scanning, PII scanning, secret scanning.**
- **SSRF protection, tool confirmation, capability sandboxing** for
  skills (`sandbox_dangerous` warns on risky skill capabilities).
- `jarvis scan` — audits your environment for privacy/security.
- `jarvis doctor` — diagnostics.

**Potential:** a private, locked-down assistant you control.

---

## 11. Extensibility & self-development

- **MCP servers** — bridge Jarvis to any app/tool via the Model Context
  Protocol (GitHub, Home Assistant, databases, browsers, etc.).
- **Skills** — packaged workflows, auto-synced, self-improving.
- **Compose** — `jarvis compose` to build, benchmark, and deploy
  Jarvis configurations.
- **Optimize** — LLM-driven config optimization.
- **Self-update** — `jarvis self-update`.

**Potential:** Jarvis is a platform — you (or it) keep adding capabilities
via skills and MCP servers, and it improves itself over time.

---

## The potential, summarized

Jarvis is a **local-first, private, self-improving personal AI** that can:
- **Chat** and reason (offline, on your hardware)
- **Act** — research the web, run code, manage files, query databases
- **Remember** — your facts, preferences, and your documents
- **Connect** to your real life — Gmail, calendar, notes, GitHub
- **Communicate** on Telegram/Slack/Discord/WhatsApp/etc.
- **Automate** — run on schedules, 24/7
- **Speak** — voice in and out
- **Extend** — 262 skills + MCP servers, auto-synced
- **Improve itself** — drafts new skills from its own mistakes
- **Stay private** — locked with your key, scanned, local

**The ceiling:** a genuine personal AI assistant that lives on your
device/server, knows you, handles your tasks, and keeps getting better —
without sending your data to a cloud.

**The honest limits:** needs a powered machine (computer/VPS/tablet+Termux)
to run the engine; the model's smarts depend on the model you run; some
features (document memory, Docker tools) need extra setup.
