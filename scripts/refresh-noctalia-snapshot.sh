#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  refresh-noctalia-snapshot.sh [--flake DIR] [--output FILE]

What it does:
  - Copies the live Noctalia settings file.
  - Normalizes it as JSON.
  - Rewrites files/themes/catppuccin/noctalia.json by default.

Options:
  --flake DIR     Dotfiles flake directory. Default: the repository root.
  --output FILE   Snapshot file to write. Default: files/themes/catppuccin/noctalia.json.
  -h, --help      Show this help.
EOF
}

flake_dir=""
output_file=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --flake)
      flake_dir="$2"
      shift 2
      ;;
    --output)
      output_file="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown argument: %s\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

script_dir="$(cd "$(dirname "$0")" && pwd -P)"
repo_dir="${flake_dir:-$(cd "$script_dir/.." && pwd -P)}"
snapshot_file="${output_file:-$repo_dir/files/themes/catppuccin/noctalia.json}"

if [[ ! -d "$repo_dir" ]]; then
  printf 'Repo directory does not exist: %s\n' "$repo_dir" >&2
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  printf 'jq is not available on PATH.\n' >&2
  exit 1
fi

tmpdir="$(mktemp -d)"
cleanup() {
  rm -rf "$tmpdir"
}
trap cleanup EXIT

source_file="${NOCTALIA_SETTINGS_FILE:-$HOME/.config/noctalia/settings.json}"

if [[ ! -f "$source_file" ]]; then
  printf 'Missing live Noctalia settings file at %s\n' "$source_file" >&2
  exit 1
fi

normalized_snapshot="$tmpdir/noctalia-settings.json"
jq . "$source_file" > "$normalized_snapshot"

mkdir -p "$(dirname "$snapshot_file")"
mv "$normalized_snapshot" "$snapshot_file"

printf 'Wrote Noctalia snapshot to %s\n' "$snapshot_file"
