#!/usr/bin/env bash
# Smoke test for google-cloud-sdk: the package is Google's own tarball kept
# whole under lib/google-cloud-sdk plus bin/ wrappers, and the two ways it
# breaks are (1) the wrapper uses wrap-program or a plain symlink, both of
# which break the launchers' root-dir resolution (they walk up from $0 to
# the enclosing bin/ and overwrite CLOUDSDK_ROOT_DIR, so the wrapper must
# exec the real launcher so $0 lands inside the payload), and (2)
# CLOUDSDK_PYTHON does not survive, which sends the launchers looking for
# the bundled interpreter.  So this checks statically that each wrapper
# exports the store python and execs the payload launcher, and dynamically
# that gcloud, gsutil and bq all answer on Guix's python -- `gcloud
# version' leads with the packaged version, which is what the build's own
# gate pins.
#
# Nothing that touches the network or an account: `gcloud auth login' and
# real API calls are for manual use.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

sdk="$out/lib/google-cloud-sdk"

for cmd in gcloud gsutil bq; do
  wrapper="$out/bin/$cmd"
  [ -x "$wrapper" ] || { echo "missing executable $wrapper" >&2; exit 1; }
  head -1 "$wrapper" | grep -q '^#!/gnu/store/' ||
    { echo "$wrapper has no store shebang: $(head -1 "$wrapper")" >&2; exit 1; }
  # CLOUDSDK_PYTHON must name the store python: unset, the launcher runs
  # the tarball's bundled CPython instead, and the whole point of the
  # package is that it runs on Guix's.
  grep -q '^export CLOUDSDK_PYTHON=/gnu/store/.*bin/python3$' "$wrapper" ||
    { echo "$wrapper does not export the store python" >&2; exit 1; }
  # exec, not wrap-program: the launchers overwrite CLOUDSDK_ROOT_DIR
  # from $0 (walking up to the enclosing bin/), so the wrapper must hand
  # them their real path as $0 or they resolve the root to $out and die.
  grep -q "^exec $sdk/bin/$cmd" "$wrapper" ||
    { echo "$wrapper does not exec the payload launcher" >&2; exit 1; }
done

# The payload the launchers resolve their root from must be the whole
# tree: platform/ holds the Python the launchers import, and the .install
# manifests are what `gcloud components' reads.
for dir in "$sdk/bin" "$sdk/platform" "$sdk/lib" "$sdk/.install"; do
  [ -d "$dir" ] || { echo "payload is missing $dir" >&2; exit 1; }
done

# gcloud-crc32c is linked, not wrapped: it is a static Go build, so it
# must run from wherever it is linked from.  It has no --version; hashing
# a fixed string is the deterministic probe (the crc32c of "hello" is a
# constant, so this also catches a wrong binary landing in the tree).
crc="$("$out/bin/gcloud-crc32c" -d hello)" ||
  { echo "gcloud-crc32c does not run" >&2; exit 1; }
[ "$crc" = "2591144780" ] ||
  { echo "unexpected crc32c of 'hello': $crc" >&2; exit 1; }

# The dynamic half: each launcher on Guix's python.  `gcloud version' and
# `gsutil --version' answer without an account.  `bq version' (not
# --version, which prints only build metadata) emits a harmless
# RequestsDependencyWarning on stderr first, so its version line is
# grepped out of the combined output.
version="$("$out/bin/gcloud" version 2>/dev/null | head -1)"
case "$version" in
  "Google Cloud SDK "[0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "unexpected gcloud version line: $version" >&2; exit 1 ;;
esac
gsver="$("$out/bin/gsutil" --version 2>/dev/null | head -1)"
case "$gsver" in
  "gsutil version: "[0-9]*) ;;
  *) echo "unexpected gsutil version line: $gsver" >&2; exit 1 ;;
esac
bqver="$("$out/bin/bq" version 2>&1 | grep -o 'BigQuery CLI [0-9.]*' | head -1)"
[ -n "$bqver" ] || { echo "bq printed no version" >&2; exit 1; }

echo "google-cloud-sdk smoke test passed ($version)"
