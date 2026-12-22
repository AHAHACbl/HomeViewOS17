#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SSH="/Users/arseny/Projects/stuff/homeview-ipad/scripts/ipad-ssh.sh"
APP="$ROOT/build/HomeViewOS17.app"

"$ROOT/build.sh"

echo "==> Deploying HomeViewOS17.app to iPad (/var/jb/Applications/HomeViewOS17.app)..."
"$SSH" "killall -9 HomeViewOS17 2>/dev/null || true; rm -rf /var/jb/Applications/HomeViewOS17.app"
"$SSH" tar-push "$APP" "/var/jb/Applications/HomeViewOS17.app"
"$SSH" "chown -R root:wheel /var/jb/Applications/HomeViewOS17.app && chmod -R 755 /var/jb/Applications/HomeViewOS17.app && uicache -p /var/jb/Applications/HomeViewOS17.app && sleep 0.6 && uiopen --bundleid com.arseny.homeviewos17"
sleep 2.0
"$SSH" 'PID=$(ps -eo pid,comm | grep "HomeViewOS17$" | head -1 | sed "s/^ *//" | cut -d" " -f1); if [ -n "$PID" ]; then echo "Running HomeViewOS17 PID=$PID"; hv-ctl jetsam "$PID" 1024 140 2>/dev/null || true; else echo "NOT RUNNING"; exit 1; fi'
