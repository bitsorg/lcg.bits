package: madx
description: MAD-X accelerator optics design and tracking code
version: "5.09.03"
source: https://github.com/MethodicalAcceleratorDesign/MAD-X
tag: "%(version)s"
requires:
  - CMake
  - zlib
  - blas
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
acknowledgment: "CERN Copyright - MIT License."
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
      -DCMAKE_BUILD_TYPE=Release \
    `# cmake_minimum_required(VERSION 2.8) at line 1, and 5.09.03 is the newest` \
    `# release (lcgcmake is a patch behind at 5.09.00), so nothing to move to.` \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
    -DCMAKE_CXX_FLAGS="$CXXFLAGS" \
    `# Build for the native macOS arch. The old hardcoded x86_64 fails on Apple` \
    `# Silicon: the Fortran compiler targets arm64, so CMake aborts on the` \
    `# CMAKE_OSX_ARCHITECTURES mismatch. uname -m -> arm64 (AS) / x86_64 (Intel);` \
    `# ignored by CMake on Linux.` \
    -DCMAKE_OSX_ARCHITECTURES="$(uname -m)" \
    -DMADX_ONLINE=OFF \
    -DMADX_INSTALL_DOC=OFF
}
