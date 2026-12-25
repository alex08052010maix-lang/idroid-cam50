#!/usr/bin/env bash
set -euo pipefail

if ! command -v adb >/dev/null 2>&1; then
  echo "adb was not found. Install Android platform-tools first." >&2
  exit 1
fi

# Select exactly one online device. Never guess when several devices are attached.
mapfile -t devices < <(adb devices | awk 'NR > 1 && $2 == "device" {print $1}')
if [[ -n "${ANDROID_SERIAL:-}" ]]; then
  if ! printf '%s\n' "${devices[@]}" | grep -Fxq "$ANDROID_SERIAL"; then
    echo "ANDROID_SERIAL is not an online adb device: $ANDROID_SERIAL" >&2
    exit 1
  fi
elif [[ ${#devices[@]} -eq 1 ]]; then
  export ANDROID_SERIAL="${devices[0]}"
elif [[ ${#devices[@]} -eq 0 ]]; then
  echo "No online adb device found. Enable USB debugging and connect the phone." >&2
  exit 1
else
  printf 'More than one device is online. Set ANDROID_SERIAL explicitly.\n' >&2
  printf '  %s\n' "${devices[@]}" >&2
  exit 1
fi

stamp="$(date +%Y%m%d-%H%M%S)"
out="camon50-baseline-$stamp"
mkdir -p "$out"

capture() {
  local name="$1"
  shift
  echo "Capturing $name"
  if ! adb shell "$@" >"$out/$name.txt" 2>&1; then
    echo "Command unavailable or denied; see $name.txt" >>"$out/$name.txt"
  fi
}

{
  echo "Captured: $(date -Is)"
  echo "Host: $(uname -srm)"
  echo "Android package: dev.idroid.panel"
  echo "Collection mode: read-only adb; no root required"
} > "$out/ABOUT.txt"

{
  for key in \
    ro.product.manufacturer ro.product.model ro.product.device \
    ro.build.version.release ro.build.version.sdk ro.build.fingerprint \
    ro.hardware ro.board.platform ro.soc.model ro.opengles.version \
    ro.boot.hardware; do
    printf '%s=' "$key"
    adb shell getprop "$key" | tr -d '\r'
  done
} > "$out/device-properties.txt"

# Pass report basenames without extensions; capture() adds exactly one .txt.
capture display dumpsys display
capture thermal dumpsys thermalservice
capture battery dumpsys battery
capture memory dumpsys meminfo dev.idroid.panel
capture package dumpsys package dev.idroid.panel

# This app-private log may be readable only on debuggable builds. Failure is harmless.
if adb shell run-as dev.idroid.panel test -r files/gpu-host.log >/dev/null 2>&1; then
  adb shell run-as dev.idroid.panel cat files/gpu-host.log > "$out/gpu-host.log" 2>&1 || true
else
  echo "Not readable with run-as on this build; export it through the app if available." \
    > "$out/gpu-host-log-unavailable.txt"
fi

cat > "$out/README.txt" <<'EOF'
CAMON 50 / iDroid read-only baseline
=====================================

This folder was produced by tools/collect-baseline.sh.
The script only reads Android properties and diagnostic services over ADB.
It does not use root, change settings, install packages, unlock the bootloader,
flash partitions, or erase data.

Before sharing:
- Review device-properties.txt and package.txt for identifiers you do not want public.
- Review gpu-host.log if present; logs can contain paths and runtime details.
- Do not share account tokens, passwords, private keys, or unrelated personal logs.

For comparable captures, use the same iDroid version, GPU driver, render scale,
screen, brightness, and workload. Record those conditions separately.
EOF

echo
echo "Baseline saved to: $out"
echo "Review the files before sharing them."
