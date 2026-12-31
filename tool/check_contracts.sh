#!/usr/bin/env bash
# Runs pur (ADR 0030) on the domain layer, prints its report,
# copies it to the GitHub job summary and turns each finding into a warning
# on its line. Always exits 0: contracts are advisory until pur matures.
# Locally: `bash tool/check_contracts.sh` (add `--list` to see the rules).
set -uo pipefail

paths=(lib/features)
report="$(dart run pur --require-contracts "$@" "${paths[@]}" 2>&1)"
status=$?
echo "$report"

if [[ -n "${GITHUB_STEP_SUMMARY:-}" ]]; then
  {
    echo "### pur contracts (advisory)"
    echo
    if [[ $status -eq 0 ]]; then
      echo "All contracts hold."
    else
      echo "pur exited with $status. Findings are warnings and do not block."
    fi
    echo
    echo '```text'
    echo "$report"
    echo '```'
  } >> "$GITHUB_STEP_SUMMARY"
fi

# A finding looks like `path/file.dart:12:1 [ensures_failed] name: ...`.
while IFS= read -r line; do
  file="${line%%:*}"
  rest="${line#*:}"
  echo "::warning file=${file},line=${rest%%:*},title=pur contract::${line}"
done < <(grep -E '^[^ :]+\.dart:[0-9]+:[0-9]+ \[' <<< "$report" || true)

exit 0
