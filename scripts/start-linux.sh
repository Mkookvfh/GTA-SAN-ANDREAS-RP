#!/usr/bin/env bash
set -euo pipefail

SERVER_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SERVER_DIR/config.json"
GAMEMODE_FILE="$SERVER_DIR/gamemodes/ls_roleplay.amx"

if [[ ! -f "$CONFIG_FILE" ]]; then
  echo "[ERROR] config.json is missing from: $SERVER_DIR" >&2
  exit 1
fi

if [[ ! -s "$GAMEMODE_FILE" ]]; then
  echo "[ERROR] gamemodes/ls_roleplay.amx is missing or empty." >&2
  echo "Download the ls-roleplay-phase-1 artifact from GitHub Actions and place it in gamemodes/." >&2
  exit 1
fi

SERVER_BIN=""
for candidate in "$SERVER_DIR/omp-server" "$SERVER_DIR/Server/omp-server"; do
  if [[ -x "$candidate" ]]; then
    SERVER_BIN="$candidate"
    break
  fi
done

if [[ -z "$SERVER_BIN" ]]; then
  echo "[ERROR] omp-server executable was not found." >&2
  echo "Extract the official open.mp Linux package first." >&2
  exit 1
fi

echo "[INFO] Starting Los Santos Roleplay with: $SERVER_BIN"
cd "$SERVER_DIR"
exec "$SERVER_BIN"
