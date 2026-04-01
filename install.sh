#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_BASE="${1:-${CODEX_HOME:-$HOME/.codex}/skills}"
DEST_DIR="${DEST_BASE}/maintainer-loop"

if [[ ! -d "${ROOT_DIR}/maintainer-loop" ]]; then
  echo "Skill source not found: ${ROOT_DIR}/maintainer-loop" >&2
  exit 1
fi

mkdir -p "${DEST_BASE}"

if [[ -e "${DEST_DIR}" ]]; then
  echo "Destination already exists: ${DEST_DIR}" >&2
  echo "Remove it first or choose another destination directory." >&2
  exit 1
fi

cp -R "${ROOT_DIR}/maintainer-loop" "${DEST_DIR}"

echo "Installed Maintainer Loop to ${DEST_DIR}"
echo "Restart Codex to pick up new skills."
