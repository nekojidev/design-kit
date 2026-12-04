#!/usr/bin/env bash
# Installs the design kit's commands and templates into a project, or for the current user.
set -euo pipefail

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$KIT_DIR/.claude"

usage() {
  cat <<'EOF'
Usage:
  install.sh <project-dir> [--force]   install into <project-dir>/.claude (commit it to share with the team)
  install.sh --user [--force]          install into ~/.claude (available in every project, only for you)

Without --force, nothing is overwritten: existing files are listed and the install stops.
EOF
}

is_forced=0
target_dir=""
for argument in "$@"; do
  case "$argument" in
    --force) is_forced=1 ;;
    --user) target_dir="$HOME" ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "Unknown option: $argument" >&2; usage >&2; exit 1 ;;
    *) target_dir="$argument" ;;
  esac
done

if [ -z "$target_dir" ]; then usage >&2; exit 1; fi
if [ ! -d "$target_dir" ]; then echo "Not a directory: $target_dir" >&2; exit 1; fi

target_dir="$(cd "$target_dir" && pwd)"
if [ "$target_dir" = "$KIT_DIR" ]; then echo "Refusing to install the kit into itself." >&2; exit 1; fi

destination_dir="$target_dir/.claude"
kit_files=()
while IFS= read -r kit_file; do
  kit_files+=("$kit_file")
done < <(cd "$SOURCE_DIR" && find . -type f | sed 's|^\./||' | sort)

conflicting_files=()
for kit_file in "${kit_files[@]}"; do
  if [ -e "$destination_dir/$kit_file" ]; then conflicting_files+=("$kit_file"); fi
done

if [ "${#conflicting_files[@]}" -gt 0 ] && [ "$is_forced" -eq 0 ]; then
  echo "These files already exist in $destination_dir:" >&2
  printf '  %s\n' "${conflicting_files[@]}" >&2
  echo "Nothing was changed. Re-run with --force to overwrite them." >&2
  exit 1
fi

for kit_file in "${kit_files[@]}"; do
  mkdir -p "$(dirname "$destination_dir/$kit_file")"
  cp "$SOURCE_DIR/$kit_file" "$destination_dir/$kit_file"
done

echo "Installed ${#kit_files[@]} files into $destination_dir"
echo "Commands: /design, /design-rfc, /design-tech · agent: design-challenger  (restart Claude Code if it is already running)"
