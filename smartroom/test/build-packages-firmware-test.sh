#!/bin/bash
# smartroom/build-packages: resolves the firmware repository and commit that
# smartroom-release is built from (a local checkout as a file:// URL, or a URL
# cloned to resolve the ref), hands them to every makepkg, and records the
# firmware commit in SOURCE. Offline: local git repositories, stub makepkg,
# repo-add, gpg and uname.
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
t=$(cd "$(mktemp -d)" && pwd -P)
trap 'rm -rf "$t"' EXIT
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
fail=0
ok() { echo "ok - $*"; }
bad() { echo "not ok - $*"; fail=1; }
gitc() { git -c user.name=test -c user.email=test@invalid "$@"; }

# build-packages in a tree of its own, with no pinned prebuilt files.
mkdir -p "$t/tree/smartroom/room"
cp "$here/../build-packages" "$t/tree/smartroom/build-packages"
printf '# nothing pinned\n' >"$t/tree/smartroom/room/prebuilt.sha256"

# The pkgs repository: the four package directories build-packages always builds.
git init -q -b smartroom/edge "$t/pkgs"
for pkg in smartroom-omarchy-helpers omarchy-mac-boot smartroom-boot-os smartroom-release; do
  mkdir -p "$t/pkgs/smartroom/pkgbuilds/$pkg"
  printf 'pkgname=%s\n' "$pkg" >"$t/pkgs/smartroom/pkgbuilds/$pkg/PKGBUILD"
done
gitc -C "$t/pkgs" add -A
GIT_COMMITTER_DATE='2026-11-10T12:00:00Z' gitc -C "$t/pkgs" commit -q -m pkgs
pkgs_commit=$(git -C "$t/pkgs" rev-parse HEAD)

# The firmware repository: omarchy-base, and a feature branch one commit ahead
# that the checkout is on. The base commit is late on 2026-11-20 at UTC-5, so
# its UTC date is the 21st (04:30 UTC). pkgver is the UTC commit time, to the
# second, so two releases built on one day still get different versions.
git init -q -b omarchy-base "$t/fw"
mkdir "$t/fw/sub"
printf 'base\n' >"$t/fw/sub/file"
gitc -C "$t/fw" add -A
GIT_COMMITTER_DATE='2026-11-20T23:30:00-05:00' gitc -C "$t/fw" commit -q -m base
base_commit=$(git -C "$t/fw" rev-parse HEAD)
gitc -C "$t/fw" checkout -q -b feature
printf 'feature\n' >"$t/fw/sub/file"
GIT_COMMITTER_DATE='2026-11-25T08:00:00Z' gitc -C "$t/fw" commit -q -am feature
feature_commit=$(git -C "$t/fw" rev-parse HEAD)
git clone -q --bare "$t/fw" "$t/fw.git"

# Stubs: an aarch64 host, makepkg that logs what it was given, repo-add and gpg.
mkdir "$t/bin"
cat >"$t/bin/uname" <<'EOF'
#!/bin/bash
[[ ${1:-} == -m ]] && echo aarch64 || exec /usr/bin/uname "$@"
EOF
cat >"$t/bin/makepkg" <<'EOF'
#!/bin/bash
pkg=${PWD##*/}
printf '%s repo=%s commit=%s date=%s pkgs=%s pkgsdate=%s\n' "$pkg" "${SMARTROOM_FIRMWARE_REPO-unset}" \
  "${SMARTROOM_FIRMWARE_COMMIT-unset}" "${SMARTROOM_FIRMWARE_DATE-unset}" \
  "${SMARTROOM_MAC_PKGS_COMMIT-unset}" "${SMARTROOM_MAC_PKGS_DATE-unset}" >>"$MAKEPKG_LOG"
[[ -z ${SMARTROOM_MACHINE_TYPES:-} ]] || printf '%s types=%s\n' "$pkg" "$SMARTROOM_MACHINE_TYPES" >>"$MAKEPKG_TYPES"
[[ -z ${SMARTROOM_MACHINE_TYPES:-} ]] || printf '%s args=%s\n' "$pkg" "$*" >>"$MAKEPKG_ARGS"
: >"$PKGDEST/$pkg-1-1-any.pkg.tar.zst"
EOF
cat >"$t/bin/repo-add" <<'EOF'
#!/bin/bash
[[ $1 == -q ]] && shift
: >"$1"
EOF
cat >"$t/bin/gpg" <<'EOF'
#!/bin/bash
echo 'public key'
EOF
chmod +x "$t/bin"/*

# run NAME=VALUE...: build-packages with only the given firmware settings.
run() {
  rm -rf "$t/out" "$t/makepkg.log" "$t/types.log" "$t/args.log"
  env -u SMARTROOM_FIRMWARE_REPO -u SMARTROOM_FIRMWARE_COMMIT -u SMARTROOM_FIRMWARE_DATE \
    -u SMARTROOM_EDGE_BOOT_PACKAGES -u SMARTROOM_ROOM_PACKAGES \
    PATH="$t/bin:$PATH" MAKEPKG_LOG="$t/makepkg.log" MAKEPKG_TYPES="$t/types.log" MAKEPKG_ARGS="$t/args.log" SMARTROOM_PKG_KEY=TESTKEY SMARTROOM_PKGS_REPO="$t/pkgs" \
    "$@" bash "$t/tree/smartroom/build-packages" "$t/out" >"$t/stdout" 2>&1
}
# expect NAME REPO COMMIT DATE: every makepkg got them and SOURCE names the commit.
expect() {
  local name=$1 repo=$2 commit=$3 date=$4 want
  want="repo=$repo commit=$commit date=$date pkgs=$pkgs_commit pkgsdate=20261110.120000"
  if [[ -f $t/makepkg.log ]] && (( $(wc -l <"$t/makepkg.log") == 4 )) &&
    ! grep -vqF -- " $want" "$t/makepkg.log" && grep -q '^smartroom-release ' "$t/makepkg.log"; then
    ok "$name: makepkg gets the firmware repo, commit and date"
  else
    bad "$name: makepkg gets the firmware repo, commit and date"
    sed 's/^/# /' "$t/stdout" "$t/makepkg.log" 2>/dev/null || true
  fi
  if [[ $(cat "$t/out/SOURCE" 2>/dev/null) == "omarchy_mac_pkgs_commit=$pkgs_commit"$'\n'"smartroom_firmware_commit=$commit" ]]; then
    ok "$name: SOURCE records the pkgs and firmware commits"
  else
    bad "$name: SOURCE records the pkgs and firmware commits"
  fi
}

run SMARTROOM_FIRMWARE_REPO="$t/fw"
expect "local checkout, no commit" "file://$t/fw" "$feature_commit" 20261125.080000

run SMARTROOM_FIRMWARE_REPO="$t/fw/sub"
expect "local checkout subdirectory" "file://$t/fw" "$feature_commit" 20261125.080000

run SMARTROOM_FIRMWARE_REPO="$t/fw" SMARTROOM_FIRMWARE_COMMIT=omarchy-base
expect "local checkout, a ref" "file://$t/fw" "$base_commit" 20261121.043000

run SMARTROOM_FIRMWARE_REPO="$t/fw.git" SMARTROOM_FIRMWARE_COMMIT="${base_commit:0:12}"
expect "local bare repository, a short SHA" "file://$t/fw.git" "$base_commit" 20261121.043000

run SMARTROOM_FIRMWARE_REPO="file://$t/fw.git"
expect "URL, no commit (origin/omarchy-base)" "file://$t/fw.git" "$base_commit" 20261121.043000

run SMARTROOM_FIRMWARE_REPO="file://$t/fw.git" SMARTROOM_FIRMWARE_COMMIT="$feature_commit"
expect "URL, a full SHA" "file://$t/fw.git" "$feature_commit" 20261125.080000

for bad_case in "SMARTROOM_FIRMWARE_REPO=$t/fw SMARTROOM_FIRMWARE_COMMIT=no-such-ref" \
                "SMARTROOM_FIRMWARE_REPO=file://$t/fw.git SMARTROOM_FIRMWARE_COMMIT=no-such-ref" \
                "SMARTROOM_FIRMWARE_REPO=$t/pkgs/../no-such-dir.git"; do
  read -ra settings <<<"$bad_case"
  if ! run "${settings[@]}" && [[ ! -e $t/makepkg.log && ! -e $t/out/SOURCE ]]; then
    ok "an unresolvable firmware commit stops before any build (${bad_case##*/})"
  else
    bad "an unresolvable firmware commit stops before any build (${bad_case##*/})"
  fi
done

# A firmware commit with room packages and smartroom-release: build-packages
# builds every recipe under its packages/ (from the commit, not the working
# tree), skips the legacy pkgs smartroom-release copy so it builds once, and
# passes the machine types under machines/.
gitc -C "$t/fw" checkout -q -b rooms "$feature_commit"
for r in smartroom-room smartroom-machine smartroom-release; do
  mkdir -p "$t/fw/packages/$r"; printf 'pkgname=%s\n' "$r" >"$t/fw/packages/$r/PKGBUILD"
done
printf '#!/bin/bash\n' >"$t/fw/packages/room-files"
for m in mac14-14:aarch64 macmini8-1:x86_64 mac14-13:aarch64; do
  mkdir -p "$t/fw/machines/${m%:*}"; printf 'type=%s\narch=%s\n' "${m%:*}" "${m#*:}" >"$t/fw/machines/${m%:*}/machine.conf"
done
gitc -C "$t/fw" add -A
GIT_COMMITTER_DATE='2026-12-07T12:00:00Z' gitc -C "$t/fw" commit -q -m rooms
rooms_commit=$(git -C "$t/fw" rev-parse HEAD)
mkdir -p "$t/fw/packages/uncommitted"; printf 'pkgname=uncommitted\n' >"$t/fw/packages/uncommitted/PKGBUILD"
run SMARTROOM_FIRMWARE_REPO="$t/fw" SMARTROOM_BUILD_ARCH=aarch64
built=$(cut -d' ' -f1 "$t/makepkg.log" 2>/dev/null | sort | xargs)
if [[ $built == "omarchy-mac-boot smartroom-boot-os smartroom-machine smartroom-omarchy-helpers smartroom-release smartroom-room" ]] &&
  (( $(grep -c '^smartroom-release ' "$t/makepkg.log") == 1 )) &&
  ! grep -vqF -- " repo=file://$t/fw commit=$rooms_commit date=20261207.120000 " "$t/makepkg.log"; then
  ok "a firmware commit with packages/ builds its recipes (including smartroom-release once) at that commit"
else
  bad "a firmware commit with packages/ builds its recipes (including smartroom-release once) at that commit (built: $built)"
  sed 's/^/# /' "$t/stdout" "$t/makepkg.log" 2>/dev/null || true
fi
if [[ $(sort "$t/types.log" 2>/dev/null | xargs) == "smartroom-machine types=mac14-13 mac14-14 smartroom-release types=mac14-13 mac14-14 smartroom-room types=mac14-13 mac14-14" ]]; then
  ok "the firmware recipes get the machine types of the build's architecture"
else
  bad "the firmware recipes get the machine types of the build's architecture"; sed 's/^/# /' "$t/types.log" 2>/dev/null || true
fi
# The room recipes depend on room programs (grim) that the build host need not
# have, and the runner cannot sudo pacman: they build with --nodeps, never
# --syncdeps (dev release run 48063752274 failed on exactly that).
if (( $(grep -c ' args=.*--nodeps' "$t/args.log" 2>/dev/null) == 3 )) && ! grep -q -- '--syncdeps' "$t/args.log"; then
  ok "the firmware recipes build with --nodeps, not --syncdeps"
else
  bad "the firmware recipes build with --nodeps, not --syncdeps"; sed 's/^/# /' "$t/args.log" 2>/dev/null || true
fi
rm -rf "$t/fw/packages/uncommitted"

# When omarchy-mac-pkgs no longer carries smartroom-release: current firmware
# commits still build it from firmware, while an older firmware commit without
# packages/smartroom-release fails explicitly.
gitc -C "$t/pkgs" rm -rq smartroom/pkgbuilds/smartroom-release
gitc -C "$t/pkgs" commit -q -m "drop smartroom-release from pkgs"
if run SMARTROOM_FIRMWARE_REPO="$t/fw" SMARTROOM_BUILD_ARCH=aarch64 &&
  (( $(grep -c '^smartroom-release ' "$t/makepkg.log") == 1 )); then
  ok "current firmware builds smartroom-release when omarchy-mac-pkgs has no copy"
else
  bad "current firmware builds smartroom-release when omarchy-mac-pkgs has no copy"
  sed 's/^/# /' "$t/stdout" "$t/makepkg.log" 2>/dev/null || true
fi
if ! run SMARTROOM_FIRMWARE_REPO="$t/fw" SMARTROOM_FIRMWARE_COMMIT="$base_commit" &&
  grep -q 'smartroom-release recipe missing' "$t/stdout"; then
  ok "an older firmware commit fails clearly when smartroom-release is in neither repo"
else
  bad "an older firmware commit fails clearly when smartroom-release is in neither repo"
  sed 's/^/# /' "$t/stdout" 2>/dev/null || true
fi

# SMARTROOM_EDGE_BOOT_PACKAGES copies only our carried boot packages (aura,
# linux-aurora, v4l2loopback-aurora) and ignores stale mesa-aurora/vulkan-aurora
# archives so retired carries never shadow Omarchy's edge channel.
mkdir -p "$t/pkgs/smartroom/pkgbuilds/aura" \
  "$t/pkgs/smartroom/pkgbuilds/linux-aurora" \
  "$t/pkgs/smartroom/pkgbuilds/v4l2loopback-aurora" "$t/edge-boot"
: >"$t/pkgs/smartroom/pkgbuilds/aura/PKGBUILD"
: >"$t/pkgs/smartroom/pkgbuilds/linux-aurora/PKGBUILD"
: >"$t/pkgs/smartroom/pkgbuilds/v4l2loopback-aurora/PKGBUILD"
gitc -C "$t/pkgs" add smartroom/pkgbuilds/aura/PKGBUILD \
  smartroom/pkgbuilds/linux-aurora/PKGBUILD \
  smartroom/pkgbuilds/v4l2loopback-aurora/PKGBUILD
gitc -C "$t/pkgs" commit -q -m "add aura, linux-aurora, and v4l2loopback-aurora markers for prebuilt boot test"
for f in aura-1-1-aarch64.pkg.tar.zst linux-aurora-1-1-aarch64.pkg.tar.zst \
         linux-aurora-headers-1-1-aarch64.pkg.tar.zst v4l2loopback-aurora-1-1-aarch64.pkg.tar.xz \
         mesa-aurora-1-1-aarch64.pkg.tar.zst vulkan-aurora-1-1-aarch64.pkg.tar.zst; do
  : >"$t/edge-boot/$f"
  : >"$t/edge-boot/$f.sig"
done
cat >"$t/tree/smartroom/network-camera-check" <<'EOF'
#!/bin/bash
exit 0
EOF
chmod +x "$t/tree/smartroom/network-camera-check"
if run SMARTROOM_FIRMWARE_REPO="$t/fw" SMARTROOM_BUILD_ARCH=aarch64 SMARTROOM_EDGE_BOOT_PACKAGES="$t/edge-boot" &&
  [[ -f $t/out/repo/aura-1-1-aarch64.pkg.tar.zst && -f $t/out/repo/linux-aurora-1-1-aarch64.pkg.tar.zst &&
     -f $t/out/repo/linux-aurora-headers-1-1-aarch64.pkg.tar.zst && -f $t/out/repo/v4l2loopback-aurora-1-1-aarch64.pkg.tar.xz &&
     ! -e $t/out/repo/mesa-aurora-1-1-aarch64.pkg.tar.zst && ! -e $t/out/repo/vulkan-aurora-1-1-aarch64.pkg.tar.zst ]]; then
  ok "SMARTROOM_EDGE_BOOT_PACKAGES copies only carried boot packages and ignores stale mesa/vulkan"
else
  bad "SMARTROOM_EDGE_BOOT_PACKAGES copies only carried boot packages and ignores stale mesa/vulkan"
  ls -la "$t/out/repo" 2>/dev/null || true
  sed 's/^/# /' "$t/stdout" 2>/dev/null || true
fi

# When aura is no longer carried in pkgs and only linux-aurora + v4l2loopback-aurora
# remain, SMARTROOM_EDGE_BOOT_PACKAGES copies linux-aurora* and v4l2loopback-aurora*
# while ignoring stale aura, mesa-aurora, and vulkan-aurora archives.
gitc -C "$t/pkgs" rm -rq smartroom/pkgbuilds/aura
gitc -C "$t/pkgs" commit -q -m "drop aura from pkgs"
if run SMARTROOM_FIRMWARE_REPO="$t/fw" SMARTROOM_BUILD_ARCH=aarch64 SMARTROOM_EDGE_BOOT_PACKAGES="$t/edge-boot" &&
  [[ -f $t/out/repo/linux-aurora-1-1-aarch64.pkg.tar.zst &&
     -f $t/out/repo/linux-aurora-headers-1-1-aarch64.pkg.tar.zst &&
     -f $t/out/repo/v4l2loopback-aurora-1-1-aarch64.pkg.tar.xz &&
     ! -e $t/out/repo/aura-1-1-aarch64.pkg.tar.zst &&
     ! -e $t/out/repo/mesa-aurora-1-1-aarch64.pkg.tar.zst &&
     ! -e $t/out/repo/vulkan-aurora-1-1-aarch64.pkg.tar.zst ]]; then
  ok "SMARTROOM_EDGE_BOOT_PACKAGES ignores stale aura when only linux-aurora and v4l2loopback-aurora are carried"
else
  bad "SMARTROOM_EDGE_BOOT_PACKAGES ignores stale aura when only linux-aurora and v4l2loopback-aurora are carried"
  ls -la "$t/out/repo" 2>/dev/null || true
  sed 's/^/# /' "$t/stdout" 2>/dev/null || true
fi

# Without a firmware setting it clones the GitHub repository (not run offline).
grep -qF 'SMARTROOM_FIRMWARE_REPO:-https://github.com/smartroomtesting/smartroomcontrollerfirmware.git' "$here/../build-packages" &&
  ok "the default firmware repository is the GitHub one" || bad "the default firmware repository is the GitHub one"
exit $fail
