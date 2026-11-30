#!/usr/bin/env bash
set -euo pipefail

DEMO_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "=== Claude Code + Postman Booth Demo Teardown ==="
echo ""

# 1. Remove generated spec
if [ -f "$DEMO_DIR/sample-api/openapi.yaml" ]; then
  rm "$DEMO_DIR/sample-api/openapi.yaml"
  echo "[OK] Removed sample-api/openapi.yaml"
else
  echo "[OK] No openapi.yaml to remove"
fi

# 2. Remove any other generated files in sample-api
find "$DEMO_DIR/sample-api" -type f ! -name '.gitkeep' -delete 2>/dev/null
echo "[OK] sample-api/ cleaned"

# 3. Remove the local Postman files generated during the demo (collection, mock)
rm -rf "$DEMO_DIR/postman" "$DEMO_DIR/.postman" "$DEMO_DIR/sample-api/postman" "$DEMO_DIR/sample-api/.postman"
echo "[OK] Removed generated postman/ and .postman/ folders"

# 4. Remind about Postman cloud artifacts (only if you pushed or deployed)
echo ""
echo "=== Manual cleanup (only if you pushed to a workspace or deployed a mock) ==="
echo "Quick way: open Claude Code and run:"
echo '  "Delete the Liftoff Content API collection and mock from my workspace"'
echo ""
echo "=== Teardown complete. Run ./scripts/setup.sh before next demo. ==="
