#!/bin/bash
# overlay-exclude: the last matching line decides, and a line starting with !
# puts a path back. The Studio keeps Omarchy's boot chain but gets our safety
# files (panic/watchdog sysctls, watchdog drop-in, mkinitcpio safety hook).
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
room=$(cd -- "$here/../room" && pwd)
fail() { echo "FAIL overlay-exclude: $*" >&2; exit 1; }

fn=$(sed -n '/^excluded() {/,/^}/p' "$room/setup-run")
[[ -n $fn ]] || fail "setup-run has no excluded()"
# excluded PATH, with HERE_DIR's overlay-exclude
check() { # check LISTFILE_DIR path -> prints excluded|kept
  ( here=$1; eval "$fn"; if excluded "$2"; then echo excluded; else echo kept; fi )
}
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
printf '%s\n' '# comment' 'etc/mkinitcpio.conf.d/*' 'etc/a' '!etc/mkinitcpio.conf.d/zz-keep.conf' >"$tmp/overlay-exclude"
[[ $(check "$tmp" etc/mkinitcpio.conf.d/90-omarchy.conf) == excluded ]] || fail "glob excludes"
[[ $(check "$tmp" etc/mkinitcpio.conf.d/zz-keep.conf) == kept ]] || fail "! puts a path back"
[[ $(check "$tmp" etc/b) == kept ]] || fail "unlisted paths are kept"
printf '%s\n' '!etc/c' 'etc/c' >"$tmp/overlay-exclude"
[[ $(check "$tmp" etc/c) == excluded ]] || fail "a later exclude beats an earlier !"

# The real list (legacy fallback in room/, plus canonical firmware packages/overlay-exclude when available).
check_real_list() {
  local dir=$1 label=$2
  for p in etc/sysctl.d/10-smartroom-panic.conf etc/systemd/system.conf.d/smartroom-watchdog.conf \
           etc/mkinitcpio.conf.d/zz-smartroom-safety.conf usr/lib/initcpio/install/smartroom-safety \
           usr/lib/initcpio/hooks/smartroom-safety usr/local/sbin/smartroom-integrity \
           usr/local/sbin/smartroom-rollback usr/lib/systemd/system/smartroom-integrity.service \
           usr/lib/systemd/system/smartroom-integrity-periodic.timer \
           etc/smartroom/integrity.conf; do
    [[ $(check "$dir" "$p") == kept ]] || fail "$label: the Studio must get $p"
  done
  for p in boot/limine.conf etc/default/limine etc/mkinitcpio.conf etc/mkinitcpio.conf.d/90-omarchy.conf \
           etc/limine-entry-tool.d/smartroom.conf etc/limine-entry-tool.d/zz-smartroomcontroller-firmware.conf \
           etc/pacman.conf usr/local/sbin/smartroom-efi-vars-save \
           usr/local/lib/smartroom/btrfs-lib.sh; do
    [[ $(check "$dir" "$p") == excluded ]] || fail "$label: Omarchy keeps $p"
  done
}
check_real_list "$room" "room/overlay-exclude"

# When SMARTROOM_FIRMWARE_DIR (or sibling smartroomcontrollerfirmware) is present,
# test its canonical packages/overlay-exclude and verify our legacy fallback matches it.
fw_dir=${SMARTROOM_FIRMWARE_DIR:-$here/../../../smartroomcontrollerfirmware}
fw_exclude=$fw_dir/packages/overlay-exclude
if [[ -f $fw_exclude ]]; then
  check_real_list "$fw_dir/packages" "firmware packages/overlay-exclude"
  strip_rules() { sed -e 's/\r$//' -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' "$1" | grep -vE '^(#|$)'; }
  diff -u <(strip_rules "$fw_exclude") <(strip_rules "$room/overlay-exclude") >/dev/null ||
    fail "room/overlay-exclude drifted from firmware packages/overlay-exclude"
else
  echo "skip - sibling smartroomcontrollerfirmware/packages/overlay-exclude not present"
fi
echo "PASS overlay-exclude"
