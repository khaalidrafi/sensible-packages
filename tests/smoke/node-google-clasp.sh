#!/usr/bin/env bash
# Smoke test for node-google-clasp: the package is the upstream npm CLI (a
# plain JavaScript program, so the "binary" is the store node reading a
# launcher script) plus a 297-tarball vendored node_modules closure that the
# build wrote itself, since `npm install' cannot run in the Guix sandbox.
# So this checks statically that the launcher points at the store node and
# that the closure actually landed -- a closure that is missing even one
# import fails only at require time -- and dynamically that the launcher
# runs far enough to print its version.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

wrapper="$out/bin/clasp"
lib="$out/lib/node_modules/@google/clasp"
entry="$lib/build/src/index.js"

[ -x "$wrapper" ] || { echo "missing executable $wrapper" >&2; exit 1; }
[ -f "$entry" ]   || { echo "missing $entry" >&2; exit 1; }

# The launcher must exec the store node on the CLI entry point: Guix is
# not FHS, so a `#!/usr/bin/env node' shebang or a `/usr/bin/env' exec
# would fail here with ENOENT.  Both lines are written by the build, so
# checking them catches the launcher being half-rewritten.
head -1 "$wrapper" | grep -q '^#!/gnu/store/' ||
  { echo "$wrapper has no store shebang: $(head -1 "$wrapper")" >&2; exit 1; }
grep -q 'bin/node' "$wrapper" ||
  { echo "$wrapper does not go through the store node" >&2; exit 1; }
grep -q -- "$entry" "$wrapper" ||
  { echo "$wrapper does not exec $entry" >&2; exit 1; }

# index.js needs its whole static import graph to resolve from $lib.
# These are the packages the entry point imports directly (commander for
# the CLI surface, google-auth-library for login, googleapis for every
# API call clasp makes); the build unpacks them from the manifest, so a
# package named here but absent from the closure is a packaging bug, not
# a lazy optional dependency.
for file in \
    build/src/index.js \
    package.json \
    node_modules/commander \
    node_modules/google-auth-library \
    node_modules/googleapis; do
  [ -e "$lib/$file" ] || { echo "closure is missing $lib/$file" >&2; exit 1; }
done

# The closure is generated from a lockfile (scripts/gen-clasp-modules.py),
# so a version bump can rename or drop a tarball and leave the tree
# incomplete.  Require it to actually resolve: --version makes commander
# answer before any command handler runs, so it proves the entry point
# ran, the store node started, and the imports loaded.  A truncated or
# moved tree fails with a module-not-found error here instead.
version="$("$wrapper" --version 2>&1 | tail -1)"
case "$version" in
  [0-9]*.[0-9]*.[0-9]*) ;;
  *) echo "clasp printed no version: $version" >&2; exit 1 ;;
esac

echo "node-google-clasp smoke test passed ($version)"
