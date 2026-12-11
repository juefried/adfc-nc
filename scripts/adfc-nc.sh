#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(dirname "$script_dir")"
cd "$repo_root"

if [[ -x "$repo_root/.venv/bin/python" ]]; then
    python_bin="$repo_root/.venv/bin/python"
elif [[ -x "$repo_root/.venv/Scripts/python.exe" ]]; then
    python_bin="$repo_root/.venv/Scripts/python.exe"
elif command -v python >/dev/null 2>&1; then
    python_bin="$(command -v python)"
else
    echo "Python nicht gefunden. Bitte .venv anlegen oder python in den PATH aufnehmen." >&2
    exit 2
fi

src_path="$repo_root/src"
if [[ -n "${PYTHONPATH:-}" ]]; then
    export PYTHONPATH="$src_path:$PYTHONPATH"
else
    export PYTHONPATH="$src_path"
fi

exec "$python_bin" -m adfc_nc "$@"
