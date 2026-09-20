#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

"$ROOT_DIR/bin/prompts-init" --dir "$TMP_DIR/prompts" --template "$ROOT_DIR/templates/prompt.md" >/dev/null
"$ROOT_DIR/bin/prompts-lint" --dir "$TMP_DIR/prompts" >/dev/null

printf 'smoke ok\n'
