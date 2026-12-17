#!/usr/bin/env bash
# Validate every tracked WebAssembly binary without treating its bytes as JS.
set -euo pipefail

mapfile -d '' modules < <(find docs -type f -name '*.wasm' -print0 | sort -z)

if (( ${#modules[@]} == 0 )); then
  echo 'No WebAssembly modules are tracked under docs/.'
  exit 0
fi

for module in "${modules[@]}"; do
  echo "Validating $module"
  wasm-tools validate "$module"
done
