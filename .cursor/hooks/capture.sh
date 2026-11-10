#!/bin/sh
# Forward one Cursor cloud hook event to the always-on ai-memory server.
# The cloud VM disk is discarded, so this does not spool locally.
set -eu
event="${1:?event name}"
bin="${HOME}/.local/bin/ai-memory"
if [ ! -x "$bin" ]; then
  bin="$(command -v ai-memory || true)"
fi
if [ -z "$bin" ]; then
  echo "ai-memory is not installed in this environment; capture skipped" >&2
  exit 0
fi
if [ -z "${AI_MEMORY_SERVER_URL:-}" ] || [ -z "${AI_MEMORY_AUTH_TOKEN:-}" ]; then
  echo "AI_MEMORY_SERVER_URL or AI_MEMORY_AUTH_TOKEN is unset; capture skipped" >&2
  exit 0
fi
exec "$bin" hook \
  --event "$event" \
  --agent cursor \
  --server-url "$AI_MEMORY_SERVER_URL" \
  --auth-token "$AI_MEMORY_AUTH_TOKEN"
