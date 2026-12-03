#!/usr/bin/env bash
set -e
echo "=== [1/2] Validating Data ==="
# Use ALLOW_INVALID=1 to bypass placeholder hash checks if needed
ALLOW_INVALID=1 python3 scripts/validate.py

echo "=== [2/2] Building Distribution Artifacts ==="
python3 scripts/build.py

echo "=== Completed Successfully ==="
echo "Generated artifacts in dist/:"
ls -lh dist/
