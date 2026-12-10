#!/bin/sh
# Starts the OneThingAI MCP server on macOS / Linux. Finds node even when it is not on the PATH
# that WorkBuddy hands to connectors (apps opened from the Dock or Finder get a minimal PATH).
# Set ONETHINGAI_NODE to the full path of node to choose one yourself.
DIR=$(cd "$(dirname "$0")" && pwd)
# WorkBuddy shows images from plain paths (/Users/...), not file:// URLs.
: "${ONETHINGAI_IMAGE_LINKS:=path}"
export ONETHINGAI_IMAGE_LINKS
FOUND=
try() { if [ -z "$FOUND" ] && [ -n "$1" ] && [ -x "$1" ] && [ ! -d "$1" ]; then FOUND=$1; fi; }
try "$ONETHINGAI_NODE"
try "$(command -v node 2>/dev/null)"
try /opt/homebrew/bin/node
try /usr/local/bin/node
try "$HOME/.volta/bin/node"
# nvm, fnm and the Node.js that WorkBuddy / CodeBuddy download for themselves; the last folder listed is the newest.
for pattern in "$HOME/.nvm/versions/node/*/bin/node" "$HOME/.local/share/fnm/node-versions/*/installation/bin/node" \
    "$HOME/.workbuddy/binaries/node/versions/*/bin/node" "$HOME/.workbuddy/binaries/node/versions/*/node" \
    "$HOME/.codebuddy/binaries/node/versions/*/bin/node" "$HOME/.codebuddy/binaries/node/versions/*/node"; do
  LAST=
  for candidate in $pattern; do [ -x "$candidate" ] && LAST=$candidate; done
  try "$LAST"
done
if [ -z "$FOUND" ]; then
  echo "[onethingai] node not found. Install Node.js 20+ from https://nodejs.org, or set ONETHINGAI_NODE to the full path of node." >&2
  exit 1
fi
exec "$FOUND" "$DIR/dist/server.cjs"
