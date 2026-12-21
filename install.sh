#!/usr/bin/env bash
# Installs the Jolt Glass theme, layout and backdrop into herdr.
# Existing files that would be replaced are copied to backups/jolt-glass-<time>/ first.
# Set JOLT_NO_SWITCH=1 to skip switching the running window to the layout.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
HOME_DIR="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
BK="$HOME_DIR/backups/jolt-glass-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$HOME_DIR/themes" "$HOME_DIR/layouts" "$HOME_DIR/backgrounds/jolt-glass"
for f in themes/jolt-glass.json layouts/jolt-glass.json backgrounds/jolt-glass/bg-v2.png settings.json; do
  if [ -f "$HOME_DIR/$f" ]; then mkdir -p "$BK/$(dirname "$f")"; cp "$HOME_DIR/$f" "$BK/$f"; fi
done
cp "$SRC/themes/jolt-glass.json"  "$HOME_DIR/themes/"
cp "$SRC/layouts/jolt-glass.json" "$HOME_DIR/layouts/"
cp "$SRC/backgrounds/jolt-glass/bg-v2.png" "$HOME_DIR/backgrounds/jolt-glass/"
python3 - "$HOME_DIR/settings.json" <<'PY'
import json, os, sys
p = sys.argv[1]
d = json.load(open(p)) if os.path.exists(p) else {}
d["theme"] = "jolt-glass"
json.dump(d, open(p, "w"), indent=2); open(p, "a").write("\n")
PY
echo "Installed into $HOME_DIR (backups in $BK)"
if [ -z "${JOLT_NO_SWITCH:-}" ] && command -v herdr-app >/dev/null; then
  herdr-app do layout.switch '{"name":"jolt-glass"}' >/dev/null && echo "Switched to the jolt-glass layout."
else
  echo "Press ctrl-shift-l in herdr to cycle to the jolt-glass layout."
fi
