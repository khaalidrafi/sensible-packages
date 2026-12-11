#!/usr/bin/env bash
# Smoke test for google-workspace-cli: the package is a Rust vendor
# ELF (the tarball Google's npm dispatcher downloads) plus patchelf and a
# wrapper.  The ways it breaks are (1) the interpreter or the libgcc_s
# rpath is wrong, so the binary fails to load on a non-FHS system, and
# (2) upstream's release asset moved on a bump, so the binary answers the
# wrong version.  `--version' catches both: it prints "gws <version>" on
# its first line and a support disclaimer on its second, so only the
# first line is compared.
#
# The MCP half (`gws mcp -s drive,sheets,gmail,script') needs a Google
# account and the Drive/Sheets/Gmail/Script APIs enabled; that is for
# manual use, not for CI.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

wrapper="$out/bin/gws"
payload="$out/lib/google-workspace-cli/gws"

[ -x "$wrapper" ] || { echo "missing executable $wrapper" >&2; exit 1; }
[ -f "$payload" ] || { echo "missing payload $payload" >&2; exit 1; }

# The wrapper is written by the build, so checking its two lines catches
# it being half-written: store bash shebang (Guix is not FHS) and the
# exec line.
head -1 "$wrapper" | grep -q '^#!/gnu/store/' ||
  { echo "$wrapper has no store shebang: $(head -1 "$wrapper")" >&2; exit 1; }
grep -q "^exec $payload" "$wrapper" ||
  { echo "$wrapper does not exec the payload" >&2; exit 1; }

# The interpreter must name the store loader, and unlike
# opencode-browse-bin the rpath is load-bearing: libgcc_s.so.1 comes
# from gcc's lib output, not glibc's, so the store loader cannot resolve
# it without being told where it is.
interp="$(readelf -l "$payload" 2>/dev/null | sed -n 's/.*Requesting program interpreter: \(.*\)]/\1/p')"
case "$interp" in
  /gnu/store/*/ld-linux-x86-64.so.2) ;;
  *) echo "interpreter not patched to the store loader: $interp" >&2; exit 1 ;;
esac
# The rpath names gcc's lib output directory: /gnu/store/<hash>-gcc-<ver>-lib/lib.
# gcc is part of the store basename, not a path segment, so the glob cannot
# ask for a "/gcc" segment -- it must glob the basename (run 48753564362's
# smoke failure: the correct rpath answered "does not name the store gcc
# lib" because the old pattern required one).
rpath="$(readelf -d "$payload" 2>/dev/null | sed -n 's/.*\(RUNPATH\|RPATH\).*\[\(.*\)\]/\2/p')"
case "$rpath" in
  /gnu/store/*gcc*lib*/lib*) ;;
  *) echo "rpath does not name the store gcc lib: $rpath" >&2; exit 1 ;;
esac

# `--version' is the safe probe (measured on this exact pin: the first
# line is "gws <version>", the second is a support disclaimer, exit 0).
version="$("$wrapper" --version 2>&1 | head -1)"
case "$version" in
  "gws "[0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "unexpected --version line: $version" >&2; exit 1 ;;
esac

echo "google-workspace-cli smoke test passed ($version)"
