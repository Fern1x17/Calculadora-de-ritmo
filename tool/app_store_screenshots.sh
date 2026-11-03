#!/bin/zsh
# Genera las capturas del App Store para iPhone 6,9" (1320x2868).
#
# Uso: tool/app_store_screenshots.sh [es|en]
#
# Crea (si no existe) un simulador "iPhone 17 Pro Max (App Store)", fija la barra
# de estado a 9:41 con batería y cobertura completas, ejecuta
# integration_test/app_store_screenshots_test.dart y guarda una captura cada vez
# que el test imprime "SCREENSHOT:<nombre>".
set -euo pipefail
export LANG=en_US.UTF-8

lang="${1:-es}"
cd "$(dirname "$0")/.."
out="app_store/screenshots/$lang/iphone_6.9"
sim_name="iPhone 17 Pro Max (App Store)"

udid=$(xcrun simctl list devices available -j | /usr/bin/python3 -c '
import json, sys
name = sys.argv[1]
for devices in json.load(sys.stdin)["devices"].values():
    for d in devices:
        if d["name"] == name:
            print(d["udid"]); sys.exit()
' "$sim_name")
if [[ -z "$udid" ]]; then
  runtime=$(xcrun simctl list runtimes -j | /usr/bin/python3 -c '
import json, sys
ios = [r for r in json.load(sys.stdin)["runtimes"] if r["platform"] == "iOS" and r["isAvailable"]]
print(ios[-1]["identifier"])')
  udid=$(xcrun simctl create "$sim_name" com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro-Max "$runtime")
fi

xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null
xcrun simctl ui "$udid" appearance light
xcrun simctl status_bar "$udid" override --time "9:41" --dataNetwork wifi --wifiMode active \
  --wifiBars 3 --cellularMode active --cellularBars 4 --operatorName "" \
  --batteryState discharging --batteryLevel 100

mkdir -p "$out"
find "$out" -name "*.png" -delete

flutter test integration_test/app_store_screenshots_test.dart -d "$udid" \
  --dart-define=SCREENSHOT_LANG="$lang" 2>&1 | while IFS= read -r line; do
  print -r -- "$line"
  if [[ "$line" == *SCREENSHOT:* ]]; then
    name="${line##*SCREENSHOT:}"
    name="${name//[^A-Za-z0-9_]/}"
    xcrun simctl io "$udid" screenshot --type=png "$out/$name.png" >/dev/null 2>&1
    print -r -- "  -> $out/$name.png"
  fi
done

swift tool/clean_screenshot_corner.swift "$out"/*.png
ls -1 "$out"
