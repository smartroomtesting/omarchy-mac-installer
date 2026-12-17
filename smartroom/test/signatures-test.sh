#!/bin/bash
# Signatures required everywhere: no pacman
# configuration the builder or the SmartRoom tools write accepts a package
# without a trusted signature. Only databases may be unsigned where their
# publisher signs none (DatabaseOptional); the build pins those by sha256.
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo=$(cd -- "$here/../.." && pwd)
builder=$repo/image-builder/bin/build-mac-image
bad() { echo "FAIL signatures: $*" >&2; exit 1; }
found=$(cd "$repo" && grep -rnE '(SigLevel|LocalFileSigLevel|RemoteFileSigLevel) = [^\\]*' image-builder/bin image-builder/builder smartroom \
  --exclude-dir=test --exclude-dir=docs 2>/dev/null |
  grep -E '(Never|TrustAll|[^e]Optional|PackageOptional|PackageNever|PackageTrustAll)' || true)
[[ -z $found ]] || bad "a configuration accepts packages without a trusted signature:"$'\n'"$found"
! grep -q 'LocalFileSigLevel = Never' "$builder" || bad "the build installs no local file unsigned"
toolchain=$(sed -n '/^prepare_toolchain()/,/^}/p' "$builder")
! grep -q 'asahi-alarm-keyring' <<<"$toolchain" || bad "format-3 toolchain must not bootstrap dropped asahi-alarm-keyring"
grep -q 'trust_key "$ROOT/builder/keys/omarchy-repository.gpg" "$OMARCHY_REPOSITORY_KEY"' <<<"$toolchain" ||
  bad "the Omarchy repository key is trusted by fingerprint"
grep -q 'trust_key "$smartroom_dir/key.asc"' <<<"$toolchain" ||
  bad "the SmartRoom package key is trusted by fingerprint"
installed=$(sed -n '/^write_installed_config()/,/^}/p' "$builder")
grep -q 'release_repo.py" require-signatures' <<<"$installed" || bad "a SmartRoom dev image requires every package signature"
echo "ok - no builder or SmartRoom pacman configuration accepts an unsigned or untrusted package"
