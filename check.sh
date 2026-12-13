#!/usr/bin/env bash
# One-command check of the upper bound in this folder. Sends nothing anywhere.
set -eo pipefail
cd "$(dirname "$0")"
sha() { if command -v sha256sum >/dev/null; then sha256sum "$@"; else shasum -a 256 "$@"; fi; }
echo "1/3  file hashes"
sha -c SHA256SUMS --quiet && echo "     all $(wc -l < SHA256SUMS | tr -d ' ') files match"
expect="$(sed -n 's/^EXPECTED_FRACTION=//p' EXPECTED)"
shift_expected="$(sed -n 's/^EXPECTED_SHIFT=//p' EXPECTED)"
echo "2/3  verify.py (Python standard library, integers only)"
python3 -I verify.py construction.json "$expect" | tee /dev/stderr | grep -q "matches the expected fraction: yes"
echo "3/3  verify_c.c (C, 128-bit integers, direct scan of every shift)"
cc="$(command -v cc || command -v gcc || command -v clang || true)"
if [ -z "$cc" ]; then echo "     no C compiler found: step 3 skipped (step 2 stands on its own)"; else
  tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
  "$cc" -O2 -o "$tmp/vc" verify_c.c
  out="$("$tmp/vc" construction.json)"; echo "$out"
  num="$(echo "$out" | sed -n 's/^numerator //p')"; den="$(echo "$out" | sed -n 's/^denominator //p')"; k="$(echo "$out" | sed -n 's/^shift //p')"
  [ "$num/$den" = "$expect" ] && [ "$k" = "$shift_expected" ] || { echo "verify_c.c disagrees" >&2; exit 1; }
  echo "     verify_c.c agrees: same fraction, same shift"
fi
echo "DONE: C <= $(sed -n 's/^VALUE=//p' EXPECTED) re-checked."
