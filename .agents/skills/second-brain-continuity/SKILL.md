---
name: second-brain-continuity
description: Enforce one shared second brain via always-on ai-memory across IDEs, local sessions, and cloud agents. Use at session start, when switching harnesses, when capturing durable decisions, or when the user mentions memory, wiki, Obsidian, handoff, or re-explaining context.
---

# Second Brain Continuity

One always-on ai-memory server is the brain. Every IDE and every cloud agent is a client. Do not create a second vault.

## How to read and write

Use the ai-memory MCP tools (search, pages, handoff). Do not look for a filesystem path on the machine you are running on.

- Local Cursor, Claude Code, and Antigravity reach the public server URL configured by `scripts/connect-clients.sh`.
- Cloud agents reach the same server via `AI_MEMORY_SERVER_URL` + `AI_MEMORY_AUTH_TOKEN` and repo hooks under `.cursor/hooks.json`.
- If the MCP server does not answer, say so. Do not invent a new wiki in the current repo or home directory.

## Obsidian

Obsidian is a pull-only viewer of the server wiki. It does not own the brain. Do not tell a cloud agent to open a Mac path.

## Page rules

- `raw/` is read-only.
- `wiki/` holds one topic per hyphenated markdown file.
- `wiki/hot.md` stays under about 25 lines: now, last change, open questions.
- Prefer a handoff when leaving a task another agent should continue.
