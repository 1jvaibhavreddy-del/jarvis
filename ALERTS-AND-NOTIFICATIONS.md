# ALERTS-AND-NOTIFICATIONS.md — Alerts, updates & notifications for Jarvis

Jarvis has a full built-in alerting system: the **digest** (periodic
summaries), the **scheduler** (triggers), **channels** (delivery), and
**operators/recipes** (pre-built automations). Verified from the installed
software.

---

## The three pieces that make alerts work

### 1. Scheduler — triggers alerts on time
`jarvis scheduler` runs tasks on cron/interval/once schedules.

```bash
jarvis scheduler create "Check for urgent inbox items" \
  --type cron --value "0 * * * *" --agent orchestrator
jarvis scheduler list
jarvis scheduler start        # the daemon that actually fires them
```
- **cron** (5-field), **interval** (seconds), **once** (ISO time).
- Full 5-field cron needs `uv pip install croniter`.

### 2. Channels — where alerts are delivered
`jarvis channel send` pushes a message to a real app. Supported types:
**telegram, discord, slack, whatsapp, signal, email, webhook, google_chat,
teams, matrix, irc, webchat, feishu, bluebubbles, sendblue**, etc.

```bash
jarvis channel send telegram "Jarvis: your build just failed"
jarvis channel list          # see connected channels
jarvis channel status        # connection health
```

### 3. Digest — the morning/periodic summary
`jarvis digest` generates a scheduled summary (messages, calendar,
health, world) and can **play it via voice (TTS)**.

```bash
jarvis digest                 # show/play today's digest
jarvis digest --fresh         # regenerate
jarvis digest --schedule "0 8 * * *"   # set the cron
jarvis digest --history       # past digests
```
Config (`[digest]`): `schedule`, `timezone`, `sections`, `tts_backend`
(kokoro = local voice), `persona`, `honorific`.

---

## Pre-built alert automations (already in this repo)

Three ready-made operators in `recipes/`:

| Recipe | What it does | Schedule |
|---|---|---|
| **morning-briefing** | Daily summary of messages/calendar/world → sent to your channel | daily |
| **inbox-watch** | Checks inbox hourly; **alerts you only when something needs attention** (urgent items) | hourly |
| **self-improving-loop** | Jarvis reviews its own failures and drafts new skills | periodic |

Activate them:
```bash
jarvis operators list
jarvis operators install <recipe.toml>
jarvis operators activate <name>     # creates the scheduled task
```

---

## Setting up alerts end-to-end (once Jarvis is running)

1. **Connect a delivery channel** (where alerts go):
   ```bash
   # Telegram (from @BotFather):
   export TELEGRAM_BOT_TOKEN=123456:ABC-DEF
   ./scripts/setup-connectors.sh
   ```
   Or use Slack, WhatsApp, email, webhook, etc.

2. **Enable the digest** (in `config/config.toml`):
   ```toml
   [digest]
   enabled = true
   schedule = "0 8 * * *"      # 8 AM daily
   sections = ["messages", "calendar", "health", "world"]
   ```

3. **Create custom alerts** via the scheduler:
   ```bash
   jarvis scheduler create "Weather alert" \
     --type cron --value "0 7 * * *" --agent orchestrator
   # (the task's prompt tells Jarvis what to check and to channel_send the result)
   ```

4. **Start the engine** so alerts actually fire:
   ```bash
   jarvis scheduler start
   ```

---

## What alerts can cover

- **Scheduled updates:** morning briefing, daily news, weather, stock/crypto checks.
- **Event alerts:** "tell me when an urgent email arrives", "alert me on build failures", "notify me of new GitHub PRs".
- **Security alerts:** `jarvis scan` results pushed to your channel on a schedule.
- **Voice notifications:** the digest plays aloud via local TTS (kokoro).
- **Custom:** any task that ends with `channel_send` becomes an alert.

## The one condition
Alerts fire from the **scheduler daemon**, which runs as part of the Jarvis
engine. So the engine must be **running** (Termux open on the tablet, or
the server on a computer/VPS) for alerts to actually reach you.

## Summary
| Need | Tool |
|---|---|
| Trigger an alert on a schedule | `jarvis scheduler` |
| Deliver to your apps | `jarvis channel send` (Telegram/Slack/WhatsApp/email…) |
| Periodic summary + voice | `jarvis digest` |
| Ready-made alert automations | `recipes/` operators (morning-briefing, inbox-watch) |
| Always-on alerts | keep the engine + scheduler running |
