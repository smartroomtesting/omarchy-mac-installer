# SmartRoom carry on omarchy-mac-installer

Rooms build from `smartroom/edge`. The Room Controller on an installed room
is `/opt/smartroom/room-controller` (`smartroom-controller.service`). A
release moves a package that already has the new name off the previous
paths. `smartroom/main` is not the line rooms build from.

`smartroom/edge` (this branch) is our active SmartRoom line on this fork
(upstream `main` plus the SmartRoom carries below). Do not merge this branch
back into `smartroom/main`.

On this branch the SmartRoom image is built from the Omarchy **edge** channel,
not stable. Upstream's edge channel now moves to `aura` and `aurora-scripts`
with format-3 inputs (`asahi-alarm` dropped); SmartRoom still installs its own
`aura` and `linux-aurora` 7.3 packages from the signed SmartRoom repo so rooms
get our carried encoder, sensor, display, and USB3 patches. The kernel
package is smartroomtesting/linux `smartroom/edge-kernel-3` (7.3.0 plus the t6021
encoder stack, the J475c SMC sensor tree, the apple-ave usage counter, and
the J475c `dcpext2`/`dcpext3` three-display device-tree wiring;
the commit is `_commit` in the pkgs recipe), not omacom/linux-aurora
`4454eda`: those encoder commits do not cherry-pick cleanly onto the pin.
The package name
`aura` stays in `policy.json`'s refused list. The builder allows it only when
the resolved package comes from the SmartRoom repo.

A SmartRoom image does not install `omarchy-settings`, and the helpers
package only carries the stable pacman template. On edge, the installed
`/etc/pacman.conf` is the edge template from the settings package the build
already accepted (`aarch64-apple/pacman-edge.conf` and its mirror list).
A template already on the root still wins, so a stable image keeps the
helpers' stable files.

The pinned Engine enrolls a **raw** first stage (`kmutil configure-boot --raw
--entry-point 2048`). It overwrites asahi's m1n1 stage 1 with
`esp/aurora/stage1.bin` only when `installer_data.json` carries
`aurora_stage1.kind = common-raw-v1` and lists that Mac. This image qualifies
`j475cap` on OS firmware `13.5` only. The next object stays `m1n1/boot.bin`.
Stage 2 on the ESP is aura's `ESP_STAGE2` build, concatenated the way
`update-m1n1` already concatenates `usr/lib/asahi-boot/m1n1.bin`. Desk-check
requires the string `aura-try` in both, because m1n1-aurora also ships a file
at `usr/share/aura/stage1/aura-raw.bin` and that file is m1n1. It also
requires the j475c device tree inside `m1n1/boot.bin` to be the kernel
package's, with both encoders `okay`, their auxiliary DMA blocks
`disabled` (enabled, they keep the encoder power domains on and the firmware
never boots again after the first session), and `dcpext2`/`dcpext3` wired
for three displays (`image-builder/builder/j475c_display_dtb.py`: both DCPs
kept `disabled` in the raw DTB for `aura` firmware gating, DARTs and
mailboxes `okay` with matching DMA ranges, four-port `typec0..3` routes,
crossbar states 4 and 6, and symmetric `port@3` endpoints), and prints the
kernel and aura
commits the image carries. It also requires that tree's SMC hwmon node to
discover temperatures (no `temperature-TH0x` left, `mTPL`, the nine
verified power keys), the apple-ave module to carry the `busy_ns`,
`active_sessions` and `frames` attributes, `cursor` `invisible` in both
`/usr/share/smartroom/hypr` files, and the room browser `room/packages` names.
It also runs `smartroom/room-lockdown-check` on the image (no local shell or
root from a classroom keyboard: locked passwords, the room user out of
`wheel`, a sudoers file with only the Room Controller's commands and
`sudo -l` agreeing, no terminal package, no key binds, VT switching off,
the power, reboot, suspend and hibernate keys ignored by logind and
Ctrl+Alt+Del masked, the kiosk config owned by the image and not copied
into a home). `room/packages` no longer installs `foot`.
`mac/engine-install` takes only an https server URL, and the production
server only with `--production`, which adds `SMARTROOM_PRODUCTION=1` to
the `firstboot.env` it puts on the ESP (the firmware's first boot refuses
production without it).

The room browser on this branch is `chromium-smartroom` (Chromium 159.0.8154.58
with direct V4L2 decode and encode), not `omarchy-chromium-bin`. It is built on a
Studio, not by `build-packages`: `room/prebuilt.sha256` pins the file,
`SMARTROOM_ROOM_PACKAGES` names the directory it is in, and
`smartroom/copy-prebuilt` copies it into the SmartRoom repo only if it
matches and signs it with the SmartRoom package key. It conflicts with
`omarchy-chromium-bin` and provides `chromium` and `/usr/bin/chromium`,
which is where the Room Controller looks for a browser.

A SmartRoom build is a **release** unless it is built with `--dev`.
`smartroom/build-image --release-version V
--release-base URL` (defaults `YYYY.MM.DD-studio-<channel>` and the release base URL passed
to `--release-base`, per install) records every installed package
(name, version, file, sha256) and writes `OUT/release/V`: those archives,
each with its publisher's signature (Arch Linux ARM, Omarchy,
or the SmartRoom key for our own), a `[smartroom-release]` database,
`PACKAGES` and `RELEASE`. The database, `PACKAGES` and `RELEASE` are signed
on the build host by `release_signer` in `build-mac-image`: the container
asks through `OUT/release/V/.sign-request`, and the secret key never enters
it. The image's `/etc/pacman.conf` names only `[smartroom-release]`
(`SigLevel = Required DatabaseRequired`), through
`/etc/pacman.d/smartroom-release` (`# release=V`, `Server = URL/V`), the
mirror file the firmware's `smartroom-release-repo switch` rewrites, so a room
changes packages only by switching to the next release. The image keeps the
signed release database, `/usr/share/smartroom/release/{PACKAGES,RELEASE}`
(+ `.sig`) and the SmartRoom public keyring in `/usr/share/pacman/keyrings`.
First boot populates it (smartroomtesting/omarchy-mac-pkgs `omarchy-mac-first-boot`
adds `smartroom` when `smartroom.gpg` ships). `smartroom/release-check`
checks `OUT/release/V` before it is published. `desk-check` runs
`smartroom/release-image-check`, which also checks that the installed
packages are `PACKAGES` exactly. A `--dev` image keeps the channel's
repositories. Every SmartRoom image's `pacman.conf` requires a trusted
signature on every package, local files included
(`release_repo.py require-signatures`); databases stay `DatabaseOptional`
on a dev image, because Arch and Omarchy sign none, and the build pins them
by sha256. Format-3 `mac-image-inputs` dropped the `asahi-alarm` repository and
`asahi-alarm-keyring` bootstrap completely; `prepare_toolchain` trusts the
Omarchy repository key and SmartRoom package key by fingerprint.
`smartroom/test/release-test.sh`, `signatures-test.sh` and
`image-builder/test/test_release_repo.py` cover it.

CI: the workflows on this fork are manual (`workflow_dispatch`-only), read-only
and without secrets, except the pull request tests and their merge gate.
`.github/workflows/check-tests.yml` (workflow `tests`) runs `bash bin/test-ci.sh`
on a pull request's head commit when a maintainer adds the `run-tests` label
(the label comes off again, so adding it after the next push runs them again),
or by hand for a pull request number or a ref. `.github/workflows/check-tests-required.yml`
adds the check `tests-required`, which passes only when `tests` passed on the
pull request's current head commit. Require `tests-required` in branch
protection, not `tests`: a `tests` job skipped for another label counts as
passing there. The tests run on `ubuntu-latest`. To use the SmartRoom build
runners, register them with this repository (or share them with it through an
organization runner group), then set the repository variable `CI_RUNS_ON` to
`["self-hosted","linux","smartroom-build"]`. Only a pull request from this
repository gets them; a fork's pull request and every run by hand stay on
`ubuntu-latest`. A pull request runs the workflow files of its own branch, so a
fork could edit them to ask for any runner this repository has: before
registering runners here, require approval for every outside contributor's
workflow run (Settings, Actions, General) and have the runner refuse a fork's
job itself. `.github/workflows/check.yml` runs `bash bin/test-ci.sh` by hand,
which executes `test/workflows.sh`, `test/all`, `image-builder/test/all`, and
`smartroom/test/all` (cloning `smartroomtesting/omarchy-mac-pkgs` at `PKGS_REF` into a
temporary directory unless `SMARTROOM_PKGS_REPO` is set). Inherited upstream
workflows stay `workflow_dispatch`-only so none of them (`mac-image`,
`mac-upload`, `mac-catalog-sign`, `mac-promote`, `mac-app-release`, etc.) run
automatically on pushes or pull requests.

Zero-touch settings (Limine checksums off, `panic=10`) come along unchanged.
The disk-split default changed here on 2026-11-25: when the install shrinks
macOS, macOS keeps only the engine's minimum (which already includes the
installer's own reserve); the extra 20 GiB is gone.

The bottom layers are Omarchy's, copied and changed only where a headless room
needs it: the image builder, the Engine, `omarchy-mac-boot` (from
`smartroomtesting/omarchy-mac-pkgs` `smartroom/edge`) and the boot chain (aura,
uboot-aurora, Limine, linux-aurora, the initramfs, vendor firmware, snapshots).
The top layer is only ours: Hyprland, `chromium-smartroom`, the room package
list and the room's own files.

## Base

| | |
| --- | --- |
| Base commit | `2ef0102131b4660d527839530da933a5e423a496` (omacom/omarchy-mac-installer main, "Fix free-space KeyError('disk0') after stub creation and clean up bare stubs (#317)") |
| Last sync | 2026-12-17 (from `c07e54c`, 226 commits: format-3 `mac-image-inputs` dropping `asahi-alarm`, `aurora-scripts` / `aura` edge boot loader support, M4/M5 Mach-O Stage 1 and confined Stage 2 payloads, Recovery 2.4.2 native polish and paired-1TR Options flow, Engine 0.9.2). |
| Channel | edge (`pkgs.omarchy.org/edge`, `arm-edge-mirror.omarchy.org`) |

## Carried patches

| # | What | Why | Upstream PR candidate? | Drop when |
| --- | --- | --- | --- | --- |
| 1 | `CARRY.md`, `smartroom/sync-upstream.sh` | This file and the sync script | No (ours) | Never |
| 2 | `image-builder`: `build-mac-image --smartroom DIR` (one profile switch; every hunk is `profile == smartroom`), plus `mac-image-check payload --os-name` and the `smartroom` profile, `finalize-root --headless`, `package_record.py --local-repository/--not-installed` | Builds the headless image from the same stable channel record as Omarchy's: no `omarchy`/`omarchy-settings`/desktop lists; our `omarchy-mac-boot` and `smartroom-omarchy-helpers` from a signed local repo; `omarchy-apply-system` replaced by the two runtime steps the boot chain needs (`install/config/snapper.sh`, the hardware deferral with `platform-setup.sh`, both the runtime's own code); no owner provisioning, Plymouth splash or display manager; the room layer runs as `setup/run` before the initramfs; the picker/stub/Limine name is "SmartRoom Firmware"; the ESP carries `omarchy/install.conf` `encrypt=0`; `/etc/limine-entry-tool.d/zz-smartroomcontroller-firmware.conf` sets `ENABLE_VERIFICATION=no` (limine-entry-tool loads that directory after `/etc/limine-entry-tool.conf`, which ships `yes`, and before `/etc/default/limine`), so `limine.conf` has no file checksums. It cannot live in `/etc/default/limine`: first boot's `limine-boot.sh` rewrites that file and keeps only `TARGET_OS_NAME`. `GRUB_CMDLINE_LINUX_DEFAULT` gains `panic=10` (reboot 10s after a kernel panic); `grub-console.sh` rewrites `GRUB_CMDLINE_LINUX` only, and `omarchy-mac-limine-cmdline` copies the default line into the UKI command line, including when first boot derives it again (on 2026-11-18 the Studio's kernel file changed after its checksum was written, and Limine 12.9.3 stopped at "Press Y to continue" with no screen or keyboard: `uri_hash_mismatch()` waits for a key when `hash_mismatch_panic: no` and panics to a prompt when `yes`). The setup tree is handed to root (`chown -R 0:0`) as it enters the image root: it comes from the host's build user (uid 1000, which is the room's own user in the image). The Omarchy release inspection (which holds the desktop runtime) is skipped for this profile; `smartroom/desk-check` and omarchy-mac-boot's own `omarchy-apple-silicon-boot-check` check the boot chain instead. The stock build is unchanged (the builder's own `image-builder/test/all` passes). **Never wait at boot:** `GRUB_CMDLINE_LINUX_DEFAULT` also gains `oops=panic softlockup_panic=1 systemd.watchdog_sec=30 fsck.repair=preen usbcore.autosuspend=-1` (the list is the firmware's `smartroom_boot_safety_cmdline`; `zero-touch-boot-test.sh` compares them; `usbcore` is built into `linux-aurora`, so only the command line turns USB autosuspend off), and `force_zero_wait` sets `timeout: 0` in the ESP `limine.conf` right after the Limine activation and refuses a file checksum, so no menu can wait for a key (Omarchy's template says `timeout: 1`). `smartroom/room/overlay-exclude` now supports `!path` (re-include; last match wins) and puts back the panic/watchdog sysctls, the systemd watchdog drop-in and the mkinitcpio safety-hook drop-in; the integrity check, `smartroom-rollback` and their units come with the overlay. `desk-check` checks all of it. | Partly: "build-mac-image: a headless profile without the desktop runtime" could be offered to omacom as a draft once rooms prove it | omacom ships a headless profile |
| 3 | `smartroom/`: `room/` (package list, Apple-list drops, overlay exclusions, the AQC113 wired profile, `setup-run`), the update and rollback wiring (`smartroom-release` in `room/packages`, the Room Controller's helper pin and the release keyring written by `setup-run`, the retired Mini snapshot and update tools and `btrfs-lib.sh` in `room/overlay-exclude`, `desk-check` assertions, `test/release-wiring-test.sh`), `build-packages`, `build-image`, `desk-check`, `release-pack`, `ac-power-check`, `hardware/` (the Studio cold-boot helpers), `recovery-branding`, `mac/engine-install`, `mac/remove-firmware`, `mac/smartroom-boot-os`, `mac/install-onto-existing-stub`, `mac/build-recovery-app`, `test/` (+ `docs/`, among them `install-zoom-room.md`, `cold-boot-checks.md` and `recovery-app.md`) | Our Apple Silicon layer and tooling only; nothing upstream reads it. Intel T2 Mac mini (`Macmini8,1`, `x86_64`) dual-boot and install scripts live in `smartroomtesting/smartroomcontrollerfirmware` under `mini-install/` | No (ours) | Never |
| 4 | `Recovery/`: SmartRoom Firmware branding of the native Recovery app that 1TR runs ("Finish setup"). Three new files: `Sources/SmartRoomBrand.swift` (every shown name), `Sources/SmartRoomWordmark.swift` (the banner, same 400 × 94 frame), `Sources/SmartRoomSnapshots.swift` (preview builds only: `--smartroom-snapshots DIR` saves every screen). One-line hunks: the shown strings in `main.swift`, `InstallerView.swift`, `EnrollmentGate.swift`, `AuthorizationPrompt.swift`, `RecoveryActions.swift`, `RecoveryOwner.swift`, `Account/RecoveryAccountCore.swift` (the recovery account's full name), the preview hook in `main.swift`; `CFBundleName` in `build-app.sh` and `Resources/en.lproj/InfoPlist.strings`; `build-app.sh` puts the MIT `LICENSE` in the bundle; `test-all.sh` compiles `SmartRoomBrand.swift` into each fixture; `Tests/AuthorizationPromptCheck.swift` expects the new prompt. Layout, sizes, colours and flow are upstream's. | Techs installing a room see this app in 1TR (and hear it with VoiceOver); it must say SmartRoom Firmware, not Omarchy. Kept on purpose, because the pinned Engine (`omarchy_recovery.validate_source`), the image builder (`recovery_app.py`) and the stub layout match on them and none is drawn: the bundle `<INSTALLER_RECOVERY_APP_NAME>.app`, its `CFBundleDisplayName` (Engine contract, see [recovery-app.md](smartroom/docs/recovery-app.md#what-still-says-omarchy)), the executable `OmarchyRecovery`, the bundle identifier, `OmarchyRecoveryBuildMode`, the `Omarchy*` type names and the `Aurora/`/`omarchy-*` paths. | Partly: "make the Recovery app's product name a build setting" (one constant, and the Engine reading the display name from the manifest instead of a literal) | omacom makes the Recovery app's name configurable |
| 5 | Fork CI, entrypoints and lints: `bin/test-ci.sh`, `test/workflows.sh`, `.github/workflows/check.yml`, PR test/gate workflows `check-tests.yml` and `check-tests-required.yml`, `workflow_dispatch`-only conversion of inherited `.github/workflows/*.yml` (including `release-dispatch.yml`), `ai-attribution-allow.txt`, `legacy-aliases.txt`, and SmartRoom headers in `README.md`/`AGENTS.md` | One Linux test entrypoint (`bin/test-ci.sh`), manual-only inherited Actions safety (`test/workflows.sh`), and tree-wide attribution and legacy-name hygiene | No (ours) | Never |

### Studio updates (smartroom-release)

The image ships `smartroom-release`, whose code lives in smartroomtesting/smartroomcontrollerfirmware
and whose recipe is smartroomtesting/smartroomcontrollerfirmware `packages/smartroom-release`.
`build-packages` pins the firmware commit it is built from like the pkgs commit:
`SMARTROOM_FIRMWARE_REPO` (a git URL, default the GitHub repository, or a local checkout
directory, handed to makepkg as a `file://` URL) and `SMARTROOM_FIRMWARE_COMMIT` (default
`origin/omarchy-base` for a URL, `HEAD` for a directory) resolve to the full commit and its
UTC date, which every makepkg gets as `SMARTROOM_FIRMWARE_REPO`, `SMARTROOM_FIRMWARE_COMMIT`
and `SMARTROOM_FIRMWARE_DATE`; the commit is recorded in `PKGS/SOURCE` as
`smartroom_firmware_commit` (`test/build-packages-firmware-test.sh`). The firmware retired the Mini's snapshot, boot-try, boot-commit and update tools.
What remains of that library is `btrfs-lib.sh` (btrfs and snapper helpers for the
Mini installer and first boot). The Studio image leaves it off (`room/overlay-exclude`);
first boot and the studio setup treat the library as optional and leave snapshots to
Omarchy and `smartroom-release` when `/etc/smartroom/omarchy-base` exists. The same
exclude list still drops the retired tools, so an older firmware checkout cannot
install them. `room/setup-run` points the Room Controller at
`/usr/bin/smartroom-release` (`SMARTROOM_SNAPSHOT_HELPER`) before the studio setup, whose
product contract requires that pin on an Omarchy-base image, and installs the public
package key as `/usr/share/smartroom/release-keyring.gpg` (`build-image` hands it over as
`release-key.asc`). A release of that image is made from a built room with
`smartroom-release build-release` (a `btrfs send` of the root plus its `m1n1/boot.bin` and UKI),
signed with the package key, and installed on other rooms with `smartroom-release update`.
Process and gaps: the pkgs `CARRY.md` ("smartroom-release: the process") and
`fw/docs/update-rollback.md`.

### Not carried

None of the old SmartRoom boot changes come along: no U-Boot `bootdelay`
patch, no own mkinitcpio `HOOKS`, no copied `asahi` hook, no own `limine.conf`
template, no `intel_iommu`, `iommu=pt` or `pm_async=off`. `panic=10` is
carried now (patch 2), as one word on `GRUB_CMDLINE_LINUX_DEFAULT`, which
first boot does not rewrite. `smartroom/room/overlay-exclude` keeps every such
file of our overlay out of the image (including `etc/limine-entry-tool.d/*`
and `etc/sysctl.d/10-smartroom-panic.conf`); Omarchy's are used unchanged,
and the checksum switch uses a new drop-in name so it is not that excluded
file. Nothing yet shows that upstream misbehaves headless without one; if the
Studio test does, it becomes a listed carry patch with its evidence. That
happened twice: the hash-less menu (patch 2, the drop-in
`ENABLE_VERIFICATION=no`, 2026-11-18; first boot's rewrite of
`/etc/default/limine` would drop it) and `panic=10`.

### Files of ours that override one of Omarchy's

None at the file level: the room layer installs only paths Omarchy does not
ship. Checked on the built image (`pacman -Qo` on every room file): no file of
an Omarchy package (omarchy-mac-boot, the Aurora boot set, smartroom-omarchy-helpers)
is overwritten. Our room files that replace someone else's:

- package defaults: `/etc/greetd/config.toml` (greetd: autologin into the
  kiosk session), `/etc/hosts` (filesystem: the same two localhost lines),
  `/etc/locale.gen` (glibc: en_US.UTF-8, as the builder also sets);
- files Omarchy's builder writes (`builder/finalize-root`): `/etc/locale.conf`
  (identical), `/etc/vconsole.conf` (`KEYMAP=us`, the builder's has the same
  keymap plus XKB lines), `/etc/localtime` (UTC, the room timezone default).

Four of Omarchy's *settings* are set by the image instead of the installer
app: `TARGET_OS_NAME` in `/etc/default/limine` (kept by our omarchy-mac-boot
patch), `ENABLE_VERIFICATION=no` in
`/etc/limine-entry-tool.d/zz-smartroomcontroller-firmware.conf` (the file first boot
does not rewrite), `panic=10` on `GRUB_CMDLINE_LINUX_DEFAULT`, and
`omarchy/install.conf` on the ESP (Omarchy's own encryption
switch, `encrypt=0`). The room setup also masks `NetworkManager-wait-online`,
as stock Omarchy's desktop setup does.

### The edge image and the power-on policy

The image to install is a published release, built and checked by the
firmware repository's release workflows (`build-packages`, `build-image`,
`desk-check`, `release-check`). `desk-check` fails an image from before the
zero-touch fixes (Limine checksums on, or `panic=10` missing). Cold-boot
checks: `smartroom/docs/cold-boot-checks.md`.

`mesa-aurora` and `vulkan-aurora` come directly from Omarchy's edge channel
(`1:26.3.0_devel.20261208` and newer, which open both the kernel's `aurora`
GPU driver and `asahi`); `desk-check` still fails on an image whose Mesa does
not open `aurora`.

`v4l2loopback-aurora` (pkgs `smartroom/pkgbuilds/v4l2loopback-aurora`) provides
the room's virtual cameras: `/dev/video30` "Network camera" (RTSP camera) and
`/dev/video31` "Document camera" (on-demand U70+ pipeline), which the Room
Controller feeds and Chromium lists as webcams (the firmware's
`etc/modprobe.d/smartroom-network-camera.conf`). It is
built for exactly the `linux-aurora` in the same repository, against that
kernel's headers (`build-packages`).
`smartroom/network-camera-check` makes `build-packages` stop on a module built
for another kernel, and `desk-check` fail on an image without the module, its
`vermagic`, the drop-ins, or the Room Controller user in `video`.

"Start up after a power failure": a Studio sets it itself at every boot
(`smartroom-ac-power.service` in the firmware repo); `smartroom/ac-power-check`
makes `desk-check` fail if the unit, its Studio-only condition or the kernel's
`macsmc-reboot` `ac_power_mode` switch is missing from an image. `mac/engine-install`
runs `pmset -a autorestart 1` at install (not on `--retry` or a dry run) and
says whether it read back. A T2 Mac mini cannot be set from Linux; the firmware repo's `mini-install/` runs the
same `pmset` before it touches the disk and, unlike the Studio's installer,
refuses to go on if the setting does not read back as 1 (a mini has no
Linux-side fallback). A real power cut is still untested. That procedure is not in this repository.

## Building

On a native aarch64 Arch Linux host with Docker:

```sh
image-builder/bin/mac-image-inputs resolve INPUTS --channel-set --channel edge \
  --recovery-app REC --cache CACHE            # REC: OUT/recovery of smartroom/mac/build-recovery-app (patch 4)
image-builder/bin/build-mac-image --inputs INPUTS --recovery-app REC --cache CACHE OUT       # stock (baseline)
SMARTROOM_PKG_KEY=<fpr> [SMARTROOM_FIRMWARE_REPO=FW] smartroom/build-packages PKGS          # our packages
smartroom/build-image --inputs INPUTS --recovery-app REC --cache CACHE --packages PKGS \
  --firmware omarchy-base [--firmware-repo BUNDLE] --keys AUTHORIZED_KEYS \
  --release-base https://releases.example.invalid/studio OUT                               # SmartRoom release
sudo smartroom/desk-check OUT/*.zip WORKDIR
sudo smartroom/release-pack OUT/*.zip REL/ID --id ID --work WORKDIR \
  --sign-key <fpr> --key-asc PKGS/key.asc --source-info firmware=<sha> ...                 # smartroom-release bundle
bash bin/test-ci.sh                                                                        # full Linux test suite
```

`desk-check` runs the image's own `smartroom-release check-root` on the image root (the root invariant, smartroomtesting/smartroomcontrollerfirmware `smartroom-release`): no path a login id or the Room Controller user owns, nothing under `/etc`, `/usr` or `/opt` a system user owns, `/`, `/etc`, `/usr`, `/usr/*` and the sudoers root's and not group/other-writable, and `visudo -c` passes. The same command gates `build-release`, the room's trial and its integrity report; its exceptions are in that code with their reasons (the old `smartroom/room/owner-allow` is gone). It also fails if the image's Recovery app
(`esp/aurora/recovery`) is not the SmartRoom build or still shows Omarchy
(`smartroom/recovery-branding app`).

A Studio release for `smartroom-release` (the trial update a room installs) is made only from such an image: `smartroom/build-image` (packages from `smartroom/build-packages`, `--firmware` the firmware commit), `smartroom/release-check`, `smartroom/desk-check`, then `smartroom/release-pack`, which runs the image's own `smartroom-release build-release --source-path` (refuses a root that fails the root invariant, writes nothing, signs nothing), signs the manifest as the build user and checks the stream again. Never patch an older release root: on 2026-11-24 a job script did (`rsync -a` of the overlay into the previous release root) and `2026.11.24-studio-edge` and `-edge-b` shipped about 200 system paths owned by the Room Controller user.

The Recovery app is the one input built on a Mac (Swift/AppKit):
`smartroom/mac/build-recovery-app --screens OUT` builds it from this checkout,
checks it as the image builder and the pinned Engine will, and saves every
screen ([recovery-app.md](smartroom/docs/recovery-app.md)). Its manifest
digest (`OUT/recovery.sha256`) is the inputs' `recovery_app_manifest_sha256`:
resolve with `--recovery-app OUT/recovery`, or, to keep a release's channel
inputs, copy its inputs file and replace only that line.

### Patch 4 on an upstream sync

1. Rebase. A conflict in patch 4 is a one-line string: take upstream's new
   wording and put `SmartRoomBrand.osName`/`.appName` where it names the
   product.
2. `python3 smartroom/recovery-branding source` (also in `smartroom/test/all`)
   lists every Omarchy/Aurora string literal upstream added to
   `Recovery/Sources`. Brand it the same way, or, if it is only a path or an
   identifier that never reaches the screen, add it to `INTERNAL_LITERALS`
   there.
3. If upstream changed the Engine's Recovery contract (`omarchy_recovery.py`:
   `APP_NAME`, the `CFBundleDisplayName` check), follow it; never brand those.
4. On a Mac: `smartroom/mac/build-recovery-app --screens OUT`, look through
   `OUT/screens`, then build the image with `OUT/recovery` and desk-check it.

## Branches

- `main`: an exact mirror of omacom's `main`. Fast-forward only, never commit to it.
- `smartroom/edge`: the active SmartRoom line rooms build from, kept up to date by merging `main` via `smartroom/sync-upstream.sh --merge`.

## Syncing with upstream

```sh
smartroom/sync-upstream.sh            # fast-forward main, show how far behind smartroom/edge is
smartroom/sync-upstream.sh --merge    # merge main into smartroom/edge locally (push with git push)
```

After a sync: run `bash bin/test-ci.sh`, then build both images and desk-check them. Patch 2 is the one most likely to conflict: it touches the builder's package phases and `configure_image`; resolve by keeping every SmartRoom hunk behind `profile == smartroom`.

All workflows in `.github/workflows/` but the pull request tests and their gate (above) are `workflow_dispatch`-only (checked by `test/workflows.sh`): none of the inherited upstream workflows (`mac-image`, `mac-upload`, `mac-catalog-sign`, `mac-promote`, `mac-app-release` and the rest) can trigger automatically on push or pull request.

## Rules

- Do not add AI-attribution or co-author/assistant trailers (`smartroom/test/ai_attribution_lint.py` checks the tree).
- Upstream PRs go to the appropriate upstream repository only as drafts reviewed and sent by the maintainer.
