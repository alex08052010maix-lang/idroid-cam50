# TECNO CAMON 50 device profile

This is the target profile assembled from device information reported during project setup. Values not independently measured against the current iDroid build are marked as unverified.

## Reported hardware and software

| Item | Value |
|---|---|
| Device | TECNO CAMON 50 / CN5 |
| SoC | MediaTek Helio G200 |
| GPU | ARM Mali-G57 MC2 |
| OS | Android 16, HiOS 16.3 |
| RAM | 12 GB reported |
| ABI | arm64-v8a |

## Graphics implications

- The GPU family is ARM Mali, not Qualcomm Adreno.
- The upstream iDroid PanVK guide explicitly discusses Mali-G57 MC2-class hardware such as Helio G99/G100. This is encouraging but does not validate the G200's kernel driver, memory coherency, Vulkan feature set, or display-buffer path.
- Turnip is Mesa's Adreno Vulkan driver. Its UBWC and Sysmem modes are Turnip-specific; do not treat them as Mali tuning options.
- The first comparison should be the vendor/system Vulkan driver versus bundled PanVK.
- Keep the system driver as a known-good fallback until PanVK passes boot, rendering, and stability checks.

## Required measurements

Capture these from the exact phone and build before changing low-level settings:

1. Vulkan device name, driver name/version, API version, and supported feature set.
2. Presence and access behavior of Mali kbase (/dev/mali0 or /dev/mali).
3. iDroid GPU host log for each driver attempt.
4. Sustained frame-time distribution, not only peak FPS.
5. Rendering correctness: black frames, corruption, flicker, and app/window composition.
6. Thermal and power behavior during a repeatable workload.

## Acceptance target

A 60 FPS target means frame delivery near 16.67 ms with low variance over a sustained workload. It is not accepted merely because the display refresh rate is set to 60 Hz.
