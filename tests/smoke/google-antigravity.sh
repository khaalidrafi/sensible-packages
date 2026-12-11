#!/usr/bin/env bash
# Smoke test for google-antigravity: the package is one 338MB vendor ELF plus
# patchelf and a wrapper whose whole point is the PATH it exports -- the
# browserless audit-and-deployment workflow shells out from agy to clasp,
# gcloud, gws and gcloud-mcp plus curl, jq and python.  So this checks
# statically that the interpreter was rewritten to the store loader (the
# binary answers ENOENT on Guix otherwise: PT_INTERP names /lib64, which the
# store has no such path for), that the wrapper carries the workflow PATH
# and the store bash shebang, and dynamically that the CLI answers the
# packaged version.  Nothing more: agy is an agent that talks to Google,
# and driving it needs an account and network, which is what manual use is
# for.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

wrapper="$out/bin/agy"
payload="$out/lib/google-antigravity/antigravity"

[ -x "$wrapper" ] || { echo "missing executable $wrapper" >&2; exit 1; }
[ -f "$payload" ] || { echo "missing payload $payload" >&2; exit 1; }

# The wrapper is written by the build, so checking its three lines catches
# it being half-written: store bash shebang (Guix is not FHS, a #!/bin/bash
# would be whatever the host happens to have), the PATH export (the
# workflow: without it agy's shells-out-to fail with command-not-found at
# audit time, far away from the package), and the exec line.
head -1 "$wrapper" | grep -q '^#!/gnu/store/' ||
  { echo "$wrapper has no store shebang: $(head -1 "$wrapper")" >&2; exit 1; }
for tool in node-google-clasp google-cloud-sdk \
            node-google-workspace-cli node-google-cloud-mcp curl jq python; do
  grep -q "$tool" "$wrapper" ||
    { echo "$wrapper does not reference $tool" >&2; exit 1; }
done
grep -q "^exec .*google-antigravity/antigravity" "$wrapper" ||
  { echo "$wrapper does not exec the payload" >&2; exit 1; }

# The interpreter must name the store loader: the kernel resolves
# PT_INTERP literally, and upstream's /lib64/ld-linux-x86-64.so.2 does not
# exist on Guix.  A patchelf regression answers ENOENT here, not at use
# time.
interp="$(readelf -l "$payload" 2>/dev/null | sed -n 's/.*Requesting program interpreter: \(.*\)]/\1/p')"
case "$interp" in
  /gnu/store/*/ld-linux-x86-64.so.2) ;;
  *) echo "interpreter not patched to the store loader: $interp" >&2; exit 1 ;;
esac

# `--version' is the safe probe: it prints the bare version and exits
# before any agent, account or network is touched (measured on this exact
# pin).  Anything else on stdout, or a nonzero exit, means the payload or
# the patching is wrong.
version="$("$wrapper" --version 2>&1)"
case "$version" in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "agy printed no version: $version" >&2; exit 1 ;;
esac

echo "google-antigravity smoke test passed ($version)"
