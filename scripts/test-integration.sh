#!/bin/bash
set -euo pipefail

script_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
repo_root="$(dirname "$script_dir")"
temporary_dir="$(mktemp -d)"
trap 'rm -rf "$temporary_dir"' EXIT

"$script_dir/prepare-apple-source.sh"

tsan=NO
sanitizer=()
if [[ "${JQ_TSAN:-0}" == 1 ]]; then
    tsan=YES
    sanitizer=(-fsanitize=thread)
fi

xcodebuild build \
    -enableThreadSanitizer "$tsan" \
    -quiet \
    -project "$repo_root/jq_ios/jq_ios.xcodeproj" \
    -scheme jq_ios \
    -configuration Release \
    -destination "platform=macOS,arch=$(uname -m)" \
    -derivedDataPath "$temporary_dir/DerivedData" \
    CODE_SIGNING_ALLOWED=NO

products="$temporary_dir/DerivedData/Build/Products/Release"
framework="$products/jq_ios.framework"
[[ -d "$framework" ]] || { echo "error: native test framework was not produced" >&2; exit 1; }

if [[ "$tsan" == YES ]]; then
    nm -u "$framework/jq_ios" | grep __tsan_init >/dev/null
fi

xcrun clang \
    ${sanitizer[@]+"${sanitizer[@]}"} -std=c11 \
    -Wall \
    -Wextra \
    -Werror \
    -F "$products" \
    "$repo_root/tests/jq_ios_parity.c" \
    -framework jq_ios \
    -lpthread \
    -Wl,-export_dynamic \
    -Wl,-rpath,"$products" \
    -o "$temporary_dir/jq_ios_parity"

DYLD_FRAMEWORK_PATH="$products" "$temporary_dir/jq_ios_parity"
