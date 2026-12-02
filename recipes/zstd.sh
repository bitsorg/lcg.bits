package: zstd
description: Zstandard real-time lossless data compression library
version: "1.5.7"
source: https://github.com/facebook/zstd
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - cpe:2.3:a:facebook:zstandard:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib --pkgconfig --cmake"
##############################
function Configure() {
  # macOS: ZSTD_LZMA_SUPPORT defaults to ON when liblzma is found, which picks up
  # a Homebrew keg bits cannot relocate. Off there, untouched on Linux.
  local _mac=()
  bits_is_macos && _mac=(-DZSTD_LZMA_SUPPORT=OFF)
  cmake -S "$BITS_CMAKE_SRC/build/cmake" -B "$BITS_CMAKE_BUILD" \
    -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_BUILD_TYPE=Release \
    -DZSTD_BUILD_SHARED=ON \
    -DZSTD_BUILD_STATIC=ON \
    -DZSTD_BUILD_PROGRAMS=ON \
    -DZSTD_BUILD_TESTS=OFF \
    "${_mac[@]}"
}
