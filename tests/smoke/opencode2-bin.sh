#!/usr/bin/env bash
# Smoke test for opencode2-bin: V2 is the channel's default `opencode'.
# The package claims the plain bin/opencode name (the name upstream's own
# installer uses; v1 is retired and opencode-bin is a deprecated alias
# that installs THIS package), plus the explicit bin/opencode2 and
# bin/opencode-v2 aliases.  So this checks statically that all three
# exist and are the same direct-exec bash wrapper, that the two
# dispatched binaries are the ELF payload under lib/opencode2/, and
# dynamically: the plain `opencode' name answers a V2 version line, and
# --help still lists the `acp' subcommand agent-org's provider spawns
# (`opencode acp').  Same Bun law as cline-bin: the wrapper must exec the
# binary itself (V2 re-executes ITSELF as a `serve' child, and routing
# through `ld-linux --library-path' breaks that self-exec), and nothing
# may point at a non-store absolute path.
set -euo pipefail
out="${1:?usage: $0 STORE-PATH}"

wrapper="$out/bin/opencode"
alias2="$out/bin/opencode2"
aliasv2="$out/bin/opencode-v2"
avx2="$out/lib/opencode2/opencode-avx2"
baseline="$out/lib/opencode2/opencode-baseline"

for exe in "$wrapper" "$alias2" "$aliasv2"; do
  [ -x "$exe" ] || { echo "missing executable $exe" >&2; exit 1; }
done
# The default claim only holds if the aliases and the plain name are the
# SAME wrapper -- nothing may diverge them.
cmp -s "$wrapper" "$alias2" || { echo "$alias2 is not $wrapper" >&2; exit 1; }
cmp -s "$wrapper" "$aliasv2" || { echo "$aliasv2 is not $wrapper" >&2; exit 1; }

# Wrapper shape: direct-exec with LD_LIBRARY_PATH exported, AVX2
# dispatched on /proc/cpuinfo, and no ld-loader routing.
grep -q 'export LD_LIBRARY_PATH=' "$wrapper" ||
  { echo "$wrapper does not export LD_LIBRARY_PATH" >&2; exit 1; }
grep -q 'avx2 /proc/cpuinfo' "$wrapper" ||
  { echo "$wrapper has no /proc/cpuinfo avx2 dispatch" >&2; exit 1; }
if grep -q -- '--library-path' "$wrapper"; then
  echo "$wrapper still execs through the ld loader (serve self-exec killer)" >&2
  exit 1
fi

# The dispatched binaries must be ELF: the Bun payload survived the
# patchelf interpreter rewrite.
for bin in "$avx2" "$baseline"; do
  [ -f "$bin" ] || { echo "missing $bin" >&2; exit 1; }
  head -c 4 "$bin" | grep -q $'ELF' ||
    { echo "$bin is not an ELF" >&2; exit 1; }
done

# Dynamic: the PLAIN name must answer a V2 line -- this is the "opencode
# is opencode2 by default" invariant, proved on the installed store item
# rather than asserted in the recipe.  Bun may JIT on first run, so warm
# it once before the grep.  The `acp' subcommand check pins the surface
# agent-org (agent-org-providers.el) spawns against drift.
"$wrapper" --version
"$wrapper" --version | grep -q 'v2\.' ||
  { echo "bin/opencode is not V2: --version did not match 'v2.'" >&2; exit 1; }
"$wrapper" --help | grep -q acp ||
  { echo "'acp' subcommand missing from --help" >&2; exit 1; }

echo "opencode2-bin smoke test passed"
