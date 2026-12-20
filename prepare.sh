#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
zip="${1:?Pass the path to C26_Lean_Review_RC1.zip}"
echo "7246e78a84ee7f319b7c37a0c10801f061a928e604a0f74f500e1dc9b5db6d89  $zip" | sha256sum -c -
work="$(mktemp -d)"
echo "Proof directory: $work/C26_Lean"
echo "Working directory: $work/compare"
unzip -q "$zip" -d "$work"
cd "$work/C26_Lean"
sha256sum -c SHA256_FINAL.txt
if [[ "${PREPARE_ONLY:-0}" != 1 ]]; then
  bash scripts/clean_rebuild.sh
  sha256sum -c SHA256_FINAL.txt
fi
mkdir "$work/compare"
cp lean-toolchain "$work/compare/"
cd "$work/compare"
cp "$here"/{Challenge.lean,Solution.lean,configuration.json} .
cat > lakefile.toml <<'TOML'
name = "C26Comparison"
version = "1.0.0"

[[require]]
name = "C26_Lean"
path = "../C26_Lean"

[[lean_lib]]
name = "Challenge"

[[lean_lib]]
name = "Solution"
TOML
if [[ "${PREPARE_ONLY:-0}" == 1 ]]; then
  echo 'Preparation only. No Lean or comparator checks run.'
  exit 0
fi
LEAN_NUM_THREADS=1 lake build Challenge Solution
(cd ../C26_Lean && sha256sum -c SHA256_FINAL.txt)
echo "Ready for the separate Comparator run in $PWD. No Comparator verdict yet."
