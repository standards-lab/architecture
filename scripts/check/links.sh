#!/usr/bin/env bash
# The check's links step: every relative link in the repository's markdown resolves. Reads no
# network.
set -euo pipefail

cd "$(dirname "$0")/../.."

fail=0
err() {
  echo "FAIL: $*" >&2
  fail=1
}

mapfile -t markdown_outside_gitignore < <(git ls-files --cached --others --exclude-standard -- '*.md' | sort)

link_targets_outside_code() {
  awk '
    /^[[:space:]]*(```|~~~)/ { in_fenced_code = !in_fenced_code; next }
    in_fenced_code { next }
    {
      line_without_code_spans = $0
      gsub(/`[^`]*`/, "", line_without_code_spans)
      if (match(line_without_code_spans, /^ {0,3}\[[^]]+\]:[[:space:]]*[^[:space:]]+/)) {
        reference_definition = substr(line_without_code_spans, RSTART, RLENGTH)
        sub(/^ {0,3}\[[^]]+\]:[[:space:]]*/, "", reference_definition)
        print FNR "\t" reference_definition
      }
      while (match(line_without_code_spans, /\]\(<[^>]*>|\]\([^)[:space:]]+/)) {
        print FNR "\t" substr(line_without_code_spans, RSTART + 2, RLENGTH - 2)
        line_without_code_spans = substr(line_without_code_spans, RSTART + RLENGTH)
      }
    }
  ' "$1"
}

uri_scheme='^[A-Za-z][A-Za-z0-9+.-]*:'

for file in "${markdown_outside_gitignore[@]}"; do
  dir=$(dirname "$file")
  while IFS=$'\t' read -r line target; do
    target=${target#<}
    target=${target%>}
    case "$target" in
      '#'*) continue ;;
    esac
    [[ "$target" =~ $uri_scheme ]] && continue
    path_without_fragment=${target%%#*}
    [ -e "$dir/$path_without_fragment" ] || err "$file:$line: link $target does not resolve"
  done < <(link_targets_outside_code "$file")
done

exit "$fail"
