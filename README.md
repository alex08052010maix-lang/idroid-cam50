# iDroid CAMON 50

Experimental private-use workbench for evaluating and adapting [iDroid](https://github.com/tiann/iDroid) on the TECNO CAMON 50.

## Target device

- SoC: MediaTek Helio G200
- GPU: ARM Mali-G57 MC2
- Android: 16 / HiOS 16.3
- Goal: a stable, responsive iOS guest experience, targeting 60 FPS where the hardware and current iDroid graphics stack allow it.

## Current direction

1. Establish a reproducible baseline with the system Vulkan driver.
2. Test the upstream PanVK path on this exact device.
3. Compare frame times, stability, rendering correctness, and power/thermal behavior.
4. Only then make device-specific changes and produce an installable APK.

Turnip is an Adreno driver and is not the target path for this Mali device. Turnip's UBWC/Sysmem settings do not tune PanVK.

## Important status

The upstream iDroid project documents Mali-G57 MC2-class support examples (Helio G99/G100), but that is not proof that the Helio G200 implementation in this phone is validated. Device testing is required. A 60 Hz display mode is not a guarantee of 60 FPS.

See [DEVICE_PROFILE.md](docs/DEVICE_PROFILE.md) and [PLAN.md](docs/PLAN.md).

## Upstream

- [iDroid source](https://github.com/tiann/iDroid)
- [PanVK on Mali](https://github.com/tiann/iDroid/blob/main/docs/gpu/mali-panvk.md)
- [GPU architecture and build notes](https://github.com/tiann/iDroid/blob/main/gpu/README.md)
- [Build instructions](https://github.com/tiann/iDroid/blob/main/docs/building.md)

Preserve upstream copyright and license notices in any derived build. Do not publish proprietary firmware or signing keys.
