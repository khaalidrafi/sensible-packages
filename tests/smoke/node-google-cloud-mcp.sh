#!/usr/bin/env bash
# Smoke test for node-google-cloud-mcp: the package is the upstream npm
# bundle (an esbuild file that already embeds the MCP SDK, yargs and zod)
# plus the six registry tarballs the bundle still requires at runtime and
# a wrapper whose job is the PATH it exports -- the server execs `gcloud'
# by name, so without google-cloud-sdk's bin on PATH startup dies with
# "gcloud executable not found" (measured).  So this checks statically
# that the wrapper exports that PATH and goes through the store node, and
# dynamically that the bundle resolves its externals far enough to answer
# --version -- which is the proof the vendored ajv tree works: the bundle
# imports ajv's runtime modules on the way to anything.
#
# Starting the actual server (`gcloud-mcp init <agent>' or a client
# attaching) needs a gcloud account and the Cloud APIs enabled; that is
# for manual use.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

wrapper="$out/bin/gcloud-mcp"
bundle="$out/lib/node_modules/@google-cloud/gcloud-mcp/dist/bundle.js"

[ -x "$wrapper" ] || { echo "missing executable $wrapper" >&2; exit 1; }
[ -f "$bundle" ]  || { echo "missing $bundle" >&2; exit 1; }

# The wrapper is written by the build, so checking its lines catches it
# being half-written: store bash shebang, the gcloud PATH (the whole
# reason this package depends on google-cloud-sdk), and the exec line
# through the store node.
head -1 "$wrapper" | grep -q '^#!/gnu/store/' ||
  { echo "$wrapper has no store shebang: $(head -1 "$wrapper")" >&2; exit 1; }
grep -q '^export PATH=/gnu/store/.*google-cloud-sdk.*bin' "$wrapper" ||
  { echo "$wrapper does not put google-cloud-sdk on PATH" >&2; exit 1; }
grep -q 'bin/node' "$wrapper" ||
  { echo "$wrapper does not go through the store node" >&2; exit 1; }

# The bundle's runtime externals: ajv and ajv-formats subpaths plus the
# packages those pull.  These are the only tree entries the bundle does
# not already embed, so a missing one fails at require time -- naming them
# here catches a regeneration that renamed or dropped a tarball.
modules="$out/lib/node_modules"
for dep in ajv ajv-formats fast-deep-equal fast-uri \
           json-schema-traverse require-from-string; do
  [ -d "$modules/$dep" ] ||
    { echo "vendored node_modules is missing $dep" >&2; exit 1; }
done

# `--version' is the safe probe: yargs answers it before the server
# starts, no account or network needed (measured on this exact pin; it is
# starting the server, not --version, that needs gcloud on PATH).
version="$("$wrapper" --version 2>&1 | head -1)"
case "$version" in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "gcloud-mcp printed no version: $version" >&2; exit 1 ;;
esac

echo "node-google-cloud-mcp smoke test passed ($version)"
