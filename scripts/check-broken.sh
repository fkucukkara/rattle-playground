#!/usr/bin/env bash
# Each broken/ lesson must be rejected by the build. If <pkg>/expected_error.txt exists,
# its first line must also appear in the output.
set -uo pipefail
cd "$(dirname "$0")/.."

BROKEN=(
  "lessons/03-contracts/broken contracts_broken"
  "lessons/04-stack/broken stack_broken"
)

failed=0
for entry in "${BROKEN[@]}"; do
  read -r pkg name <<<"$entry"
  echo "== //$pkg:$name (must fail)"
  if out="$(bazel build "//$pkg:$name" 2>&1)"; then
    echo "FAIL: $pkg verified, but it must be rejected"
    failed=1
    continue
  fi
  if [[ -f "$pkg/expected_error.txt" ]]; then
    if ! grep -qF -- "$(head -n1 "$pkg/expected_error.txt")" <<<"$out"; then
      echo "FAIL: $pkg failed, but not with the recorded error"
      failed=1
    fi
  else
    echo "WARN: $pkg/expected_error.txt is missing; the error text is not recorded yet"
  fi
done

exit "$failed"
