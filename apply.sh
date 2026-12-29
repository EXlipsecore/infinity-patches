#!/usr/bin/env bash
set -euo pipefail

CHECK_ONLY=0
if [ "${1:-}" = "--check" ]; then
  CHECK_ONLY=1
  shift
fi

ROM_ROOT="${1:-$(pwd)}"
PATCH_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -d "$ROM_ROOT/build/soong" ]; then
  echo "Error: '$ROM_ROOT' does not look like an Android source root." >&2
  exit 1
fi

REPOS=(
  "build/soong"
  "device/qcom/sepolicy_vndr/sm8550"
  "frameworks/av"
  "frameworks/base"
  "frameworks/native"
  "packages/apps/LunarisDolby"
  "packages/modules/Bluetooth"
  "system/sepolicy"
  "vendor/infinity"
  "vendor/oneplus/sm8550-common"
)

for repo in "${REPOS[@]}"; do
  patch_dir="$PATCH_ROOT/$repo"
  target_dir="$ROM_ROOT/$repo"
  [ -d "$patch_dir" ] || continue
  if [ ! -d "$target_dir/.git" ]; then
    echo "SKIP (missing repo): $repo"
    continue
  fi
  echo "=== $repo ==="
  for p in "$patch_dir"/*.patch; do
    [ -f "$p" ] || continue
    subj=$(git mailinfo /dev/null /dev/null < "$p" | sed -n 's/^Subject: //p')
    if git -C "$target_dir" log -n 40 --format='%s' | grep -xF "$subj" >/dev/null; then
      echo "  ALREADY APPLIED: $(basename "$p")"
      continue
    fi
    if [ "$CHECK_ONLY" -eq 1 ]; then
      git -C "$target_dir" apply --check "$p"
      echo "  CHECK OK: $(basename "$p")"
    else
      git -C "$target_dir" am --keep-cr --3way "$p"
      echo "  APPLIED: $(basename "$p")"
    fi
  done
done

# Apply OPlusCamera A17 overlay blobs onto stock TheMuppets vendor/oneplus/{aston,astonc}
OVERLAY_SRC="$ROM_ROOT/vendor/oplus/camera/aston-vendor-overlay"
for dev in aston astonc; do
  DEV_VENDOR="$ROM_ROOT/vendor/oneplus/$dev"
  DEV_PATCH="$PATCH_ROOT/vendor/oneplus/$dev/0001-$dev-Wire-OPlusCamera-A17-overlay-blobs.patch"
  if [ -d "$OVERLAY_SRC" ] && [ -d "$DEV_VENDOR/.git" ] && [ -f "$DEV_PATCH" ]; then
    echo "=== vendor/oneplus/$dev (OPlusCamera A17 overlay) ==="
    subj="$dev: Wire OPlusCamera A17 overlay blobs"
    if git -C "$DEV_VENDOR" log -n 20 --format='%s' | grep -xF "$subj" >/dev/null; then
      echo "  ALREADY APPLIED: $(basename "$DEV_PATCH") + overlay blobs"
    elif [ "$CHECK_ONLY" -eq 1 ]; then
      git -C "$DEV_VENDOR" apply --check "$DEV_PATCH"
      echo "  CHECK OK: $(basename "$DEV_PATCH") + $(find "$OVERLAY_SRC" -type f | wc -l) overlay blobs"
    else
      cp -a "$OVERLAY_SRC/." "$DEV_VENDOR/"
      git -C "$DEV_VENDOR" apply "$DEV_PATCH"
      git -C "$DEV_VENDOR" add -A
      git -C "$DEV_VENDOR" commit -m "$subj"
      echo "  APPLIED: $(basename "$DEV_PATCH") + overlay blobs"
    fi
  fi
done

echo "Done."
