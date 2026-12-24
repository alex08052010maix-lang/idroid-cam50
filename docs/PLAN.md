# Development plan

## Phase 1: baseline and compatibility

- [ ] Record the exact iDroid version/commit and APK build provenance.
- [ ] Capture the system Vulkan device/driver identity and feature report.
- [ ] Boot with the system GPU driver and save the complete GPU host log.
- [ ] Record a repeatable workload and frame-time baseline.

## Phase 2: PanVK validation

- [ ] Confirm the bundled PanVK library is present in the APK.
- [ ] Select PanVK explicitly in iDroid's GPU Driver settings.
- [ ] Capture the PanVK driver identity check and complete GPU host log.
- [ ] Verify image output, app rendering, compositor behavior, and sustained stability.
- [ ] Compare frame-time distributions against the system driver.

Do not force Turnip or its UBWC/Sysmem options on the Mali target.

## Phase 3: targeted optimization

Only change a component after a measurement identifies it as a bottleneck.

Candidate areas:
- PanVK feature-floor compatibility and driver selection.
- AHardwareBuffer allocation/import and acquire-fence handling.
- Metal-to-Vulkan submission and synchronization.
- Shader compilation/cache behavior.
- Compositor path and display presentation latency.

Keep conservative fallbacks. Avoid broad service removal until guest dependencies are mapped and a recovery path exists.

## Phase 4: APK and verification

- [ ] Build from a pinned upstream iDroid revision.
- [ ] Preserve upstream and third-party license notices.
- [ ] Produce a debug-signed APK for private device testing.
- [ ] Verify APK signature and package metadata.
- [ ] Install and test on the CAMON 50.
- [ ] Record results and only then consider a persistent release-signing setup.

## Performance target

Aim for stable 60 FPS where supported by the device and guest workload. Treat 120 FPS as out of scope until 60 FPS is demonstrated with frame-time measurements. A 60 Hz refresh setting alone is not proof of rendering performance.

## Current technical finding

Upstream iDroid already has a PanVK integration path, including Mali kbase detection, PanVK driver identity checks, conservative extension filtering, MediaTek display-buffer handling, shader cache tuning, and a reduced feature-floor mode. The project should validate and adapt that existing path for this exact G200 device rather than attempting to write a new Mali driver.
