#!/usr/bin/env sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cat "$ROOT"/release-parts/part*.b64 | tr -d '\r\n' | base64 -d > "$ROOT/MergedVolumeDeltaProfile_V1_8_Source_Public.zip"
EXPECTED="18e1ed9476ba6a7fd6886d14b5f2c88bfa19c765fd259114f622156c6707c6e0"
ACTUAL="$(sha256sum "$ROOT/MergedVolumeDeltaProfile_V1_8_Source_Public.zip" | awk '{print $1}')"
if [ "$ACTUAL" != "$EXPECTED" ]; then
  rm -f "$ROOT/MergedVolumeDeltaProfile_V1_8_Source_Public.zip"
  echo "SHA256 mismatch: $ACTUAL" >&2
  exit 1
fi
echo "Restored and verified: $ROOT/MergedVolumeDeltaProfile_V1_8_Source_Public.zip"
