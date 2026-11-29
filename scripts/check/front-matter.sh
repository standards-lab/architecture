#!/usr/bin/env bash
# The check's front-matter step: every page, each markdown file outside context/, CLAUDE.md, and
# STANDARDS.md, opens with the front matter its type requires. Reads no network.
set -euo pipefail

cd "$(dirname "$0")/../.."

fail=0
err() {
  echo "FAIL: $*" >&2
  fail=1
}

mapfile -t markdown_outside_gitignore < <(git ls-files --cached --others --exclude-standard -- '*.md' | sort)

closed_front_matter() {
  awk 'NR == 1 { if ($0 != "---") exit; next } $0 == "---" { closed = 1; exit } { block = block $0 "\n" }
    END { if (closed) printf "%s", block }' "$1"
}

is_page() {
  case "$1" in
    context/* | CLAUDE.md | STANDARDS.md) return 1 ;;
  esac
}

front_matter_value() {
  sed -n "s/^$2:[[:space:]]*\(.*[^[:space:]]\)[[:space:]]*$/\1/p" <<<"$1" | head -n1
}

for file in "${markdown_outside_gitignore[@]}"; do
  is_page "$file" || continue
  fields=$(closed_front_matter "$file")
  if [ -z "$fields" ]; then
    err "$file: no front matter"
    continue
  fi
  type=$(front_matter_value "$fields" type)
  case "$type" in
    index) required=() ;;
    principle) required=(level) ;;
    architecture) required=(status) ;;
    standard) required=(architecture status) ;;
    '') required=() ;;
    *)
      err "$file: type $type is not index, principle, architecture, or standard"
      required=()
      ;;
  esac
  for key in key name type "${required[@]}"; do
    [ -n "$(front_matter_value "$fields" "$key")" ] || err "$file: front matter lacks $key${type:+ (required for type $type)}"
  done
done

exit "$fail"
