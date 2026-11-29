#!/usr/bin/env bash
# The check runs its three steps in order, each runnable alone: scripts/check/links.sh, every
# relative markdown link resolves; scripts/check/front-matter.sh, every page opens with the front
# matter its type requires; and scripts/check/lints.sh, lint-context and lint-references pass.
# Every step runs even when an earlier one fails, so the check reports every failure, and it exits
# 1 if any step fails. Reads no network and writes nothing.
set -uo pipefail

fail=0
for step in links front-matter lints; do
  bash "$(dirname "$0")/check/$step.sh" || fail=1
done

if [ "$fail" -ne 0 ]; then
  exit 1
fi
echo "All checks passed."
