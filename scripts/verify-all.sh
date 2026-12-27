#!/usr/bin/env bash
# Builds (and so verifies) every lesson and solution, runs each binary and compares its output.
set -euo pipefail
cd "$(dirname "$0")/.."

# Bazel package, then target name.
TARGETS=(
  "lessons/01-hello hello"
  "lessons/02-ownership ownership"
  "lessons/03-contracts contracts"
  "lessons/04-stack stack"
  "solutions/01-hello hello_solution"
  "solutions/02-ownership ownership_solution"
  "solutions/03-contracts contracts_solution"
  "solutions/04-stack stack_solution"
)

failed=0
for entry in "${TARGETS[@]}"; do
  read -r pkg name <<<"$entry"
  echo "== //$pkg:$name"
  if ! bazel build "//$pkg:$name"; then
    echo "FAIL: $pkg did not build or verify"
    failed=1
    continue
  fi
  actual="$(bazel-bin/$pkg/$name)"
  if [[ "$actual" != "$(cat "$pkg/expected_output.txt")" ]]; then
    echo "FAIL: $pkg printed something other than expected_output.txt:"
    echo "$actual"
    failed=1
  fi
done

bash scripts/check-broken.sh || failed=1

exit "$failed"
