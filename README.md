# Infinity-X 17 patches (aston / astonc)

Patches for Project Infinity-X Android 17 builds on OnePlus 12R (aston) and OnePlus Ace 3 (astonc).

## What is included

- `build/soong/` - allow `com.color.*` in boot jars list (OPlusCamera / OppoGallery2)
- `device/qcom/sepolicy_vndr/sm8550/` - allow `opluscamera_app` DSP access
- `frameworks/av/` - OPlus CameraService hooks, still capture timestamp fix, Google Lens deadlock fix, OPlus HDR MP4 metadata
- `frameworks/base/` - Gallery file manager redirect, live SuperVOOC charging power (Vbus * |Ibat|, no 0W/0mA, ON/OFF toggle sync), AOD/Lockscreen live charging refresh + 3-line wrap
- `frameworks/native/` - hardware LTPO `test_te` (1-120Hz) overlay, RefreshRateSelector 90Hz/60Hz stuck fix, OPLUS Fusion Light Sensor auto-brightness fix
- `system/sepolicy/` - label `ro.surface_flinger.panel_refresh_rate_node` for user builds
- `vendor/infinity/` - enable `game_default_frame_rate_override` for 120 FPS games on LTPO Auto
- `packages/apps/LunarisDolby/` - fix Dolby toggle-OFF control loss and profile switch retry
- `packages/modules/Bluetooth/` - fix BT turn-off crashes, earbud reconnects, HFP/AVRCP/ACL/SDP stability, and 12s A2DP connect timeout

## Apply

From the ROM root directory:

```bash
git clone -b 17 https://github.com/EXlipsecore/infinity-patches .infinity-patches
./.infinity-patches/apply.sh .
```

Dry run:

```bash
./.infinity-patches/apply.sh --check .
```
