#!/bin/bash
set -euo pipefail
# Running inside ghcr.io/openwrt/sdk:x86_64-25.12.7 with SDK downloaded via setup.sh in cwd
bash setup.sh
ROOT="$(pwd)"
cd /feedfiles
ls ./*.apk >/dev/null
"$ROOT/staging_dir/host/bin/apk" mkndx \
  --root "$ROOT" \
  --keys-dir "$ROOT" \
  --allow-untrusted \
  --sign /work/private-key.pem \
  --output packages.adb ./*.apk
"$ROOT/staging_dir/host/bin/apk" adbdump --format json packages.adb > /tmp/adbdump.json
if [ -x "$ROOT/scripts/make-index-json.py" ]; then
  IDX="$ROOT/scripts/make-index-json.py"
else
  IDX="python3 $ROOT/scripts/make-index-json.py"
fi
$IDX -f apk -a x86_64 - < /tmp/adbdump.json > index.json
$IDX -f apk -a x86_64 -p - < /tmp/adbdump.json > Packages.manifest
