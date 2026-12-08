#!/usr/bin/env bash
# Every `comm` in smartroom/release-check runs under LC_ALL=C, like the sorts
# that feed it. Without it, comm compares in the runner's locale: the
# production publish of 2026.12.08.1808 stopped with
# "comm: input is not in sorted order" after both trees had verified.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
check() {
  python3 - "$1" <<'PY'
import re, sys
bad = []
for n, line in enumerate(open(sys.argv[1], encoding="utf-8").read().splitlines(), 1):
    if line.lstrip().startswith("#"):
        continue
    # split a shell line into pipeline / list stages
    for stage in re.split(r"\||&&|\|\||;", line):
        words = stage.split()
        # drop leading env assignments and redirections
        i = 0
        assigns = []
        while i < len(words) and (re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", words[i]) or words[i] in ("<",) or words[i].startswith("<(")):
            assigns.append(words[i])
            i += 1
        if i < len(words) and words[i] == "comm":
            if not any(a in ("LC_ALL=C", "LC_ALL=POSIX") for a in assigns):
                bad.append(f"{sys.argv[1]}:{n}: comm without LC_ALL=C: {stage.strip()}")
if bad:
    print("\n".join(bad))
    sys.exit(1)
PY
}
check "$here/../release-check"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
printf 'x | LC_ALL=C sort | comm -23 - y\n' >"$T/bad"
if check "$T/bad" >/dev/null; then echo "lint missed a comm without LC_ALL=C" >&2; exit 1; fi
printf 'x | LC_ALL=C sort | LC_ALL=C comm -23 - y\n' >"$T/good"
check "$T/good"
echo "release-check-locale-test: ok"
