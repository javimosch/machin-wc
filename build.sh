#!/usr/bin/env bash
set -euo pipefail
MACHIN="${MACHIN:-machin}"
"$MACHIN" encode flags.src wc.src > wc.mfl
"$MACHIN" build wc.mfl -o machin-wc
echo "built ./machin-wc"
