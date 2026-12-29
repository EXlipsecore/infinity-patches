# Infinity-X 17 patches (aston / astonc)

Patches for Project Infinity-X Android 17 builds on OnePlus 12R (aston) and OnePlus Ace 3 (astonc).

## What is included

- `build/soong/` - allow `com.color.*` in boot jars list (OPlusCamera / OppoGallery2)
- `device/qcom/sepolicy_vndr/sm8550/` - allow `opluscamera_app` DSP access
- `frameworks/av/` - OPlus CameraService hooks, still capture timestamp fix, Google Lens deadlock fix, OPlus HDR MP4 metadata
- `frameworks/base/` - Gallery file manager redirect, accurate 2S dual-cell charging power (`2 * V_cell * |I_batt|`, no Vbus inflation or 5V under-reporting, ON/OFF toggle sync) + dual-cell battery capacity/SOH fix, AOD/Lockscreen live charging refresh + 3-line wrap
- `frameworks/native/` - RefreshRateSelector 90Hz/60Hz stuck fix, OPLUS Fusion Light Sensor auto-brightness fix
- `system/sepolicy/` - label `ro.surface_flinger.refresh_rate_overlay_node` for user builds
- `vendor/infinity/` - enable `game_default_frame_rate_override` for 120 FPS games on LTPO Auto, drop Glimpse gallery
- `vendor/oneplus/` - SP-HAL `public.libraries.txt` + OPlusCamera A17 overlay wiring for `aston` and `astonc`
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
