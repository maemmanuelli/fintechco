#!/usr/bin/env bash
# Blocks any shell command that tries to read secrets. Exit 2 = deny and tell Claude why.
INPUT=$(cat)
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
if echo "$CMD" | grep -Eq '(\.env([^.a-zA-Z0-9_]|$)|printenv|(^|[;&|[:space:]])env[[:space:]]*($|[;&|])|FRED_API_KEY)'; then
  echo "Blocked by bank policy: the agent may not read .env files or print secrets." >&2
  exit 2
fi
exit 0
