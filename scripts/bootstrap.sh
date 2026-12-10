#!/usr/bin/env bash
# Configure, build and test. Uses Conan when available, otherwise system GTest.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

BUILD_DIR="${BUILD_DIR:-build/dev}"
BUILD_TYPE="${BUILD_TYPE:-Debug}"
JOBS="${JOBS:-$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)}"

# 确保不使用 libc++：清掉可能从外部继承的 libc++ 选项。
# Clang 默认链接系统 libstdc++，与系统 Qt5 的 ABI 一致。
unset CXXFLAGS LDFLAGS 2>/dev/null || true

generator=()
command -v ninja >/dev/null 2>&1 && generator=(-G Ninja)

conan_args=()
if [[ "${USE_CONAN:-1}" == 1 ]] && command -v conan >/dev/null 2>&1 && [[ -f conanfile.txt ]]; then
  conan install . -of "$BUILD_DIR/conan" -s build_type="$BUILD_TYPE" --build=missing
  conan_args=(
    -DCMAKE_TOOLCHAIN_FILE="$BUILD_DIR/conan/conan_toolchain.cmake"
    -DCMAKE_PREFIX_PATH="$BUILD_DIR/conan"
  )
fi

cmake -S . -B "$BUILD_DIR" "${generator[@]}" \
  -DCMAKE_BUILD_TYPE="$BUILD_TYPE" "${conan_args[@]}"
cmake --build "$BUILD_DIR" -j "$JOBS"
ctest --test-dir "$BUILD_DIR" --output-on-failure
