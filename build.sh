#!/bin/bash
# GamerOS: Debian 12 minimal + Openbox, tuned for 4 GB RAM / 32 GB disk
set -euo pipefail
cd "$(dirname "$0")"
rm -rf work && mkdir work && cd work

lb config \
  --mode debian \
  --system live \
  --mirror-bootstrap http://deb.debian.org/debian/ \
  --mirror-chroot http://deb.debian.org/debian/ \
  --mirror-binary http://deb.debian.org/debian/ \
  --mirror-chroot-security http://security.debian.org/debian-security/ \
  --mirror-binary-security http://security.debian.org/debian-security/ \
  --distribution bookworm \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --bootappend-live "boot=live components quiet loglevel=0 mitigations=off nowatchdog transparent_hugepage=madvise zswap.enabled=0 i915.enable_guc=2 i915.enable_fbc=1 intel_pstate=passive" \
  --debian-installer none \
  --archive-areas "main contrib non-free non-free-firmware" \
  --apt-recommends false \
  --memtest none \
  --firmware-chroot true \
  --iso-volume GAMEROS

mkdir -p config/package-lists config/includes.chroot config/hooks/live
cp ../packages.list.chroot config/package-lists/gameros.list.chroot
cp -r ../overlay/. config/includes.chroot/
cp ../hooks/*.hook.chroot config/hooks/live/ 2>/dev/null || true

lb build
mv live-image-amd64.hybrid.iso ../gameros.iso
