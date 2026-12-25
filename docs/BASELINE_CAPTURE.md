# CAMON 50 baseline capture

Run this from Fedora/Arch (or another Linux host) with Android platform-tools installed:

```bash
chmod +x tools/collect-baseline.sh
./tools/collect-baseline.sh
```

Connect the TECNO CAMON 50 with USB debugging enabled and authorize the host.
If multiple devices are connected, set `ANDROID_SERIAL` to the intended adb serial.

The script is deliberately read-only and does not require root. It captures selected
device properties, display/thermal/battery diagnostics, iDroid process memory, package
metadata, and the iDroid GPU-host log when `run-as` permits access.

It does **not** measure frame-time percentiles by itself. Treat it as the first
reproducible environment snapshot, not as proof of FPS. Capture separate runs under
the system driver and PanVK, with the same screen and workload, and record render
scale and iDroid version alongside each run.

Review the output before sharing it: diagnostic logs can contain device identifiers,
paths, and other runtime details.
