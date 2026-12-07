package: fcalclusterer
description: FcalClusterer forward calorimeter clustering for ILC
version: "01.01"
tag: "v01-01"
source: https://github.com/FCalSW/FCalClusterer.git
requires:
  - CMake
  - ilcutil
  - LCIO
  - gear
  - marlin
  - marlinutil
  - DD4hep
  - ROOT
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# 01.01 declares CMAKE_MINIMUM_REQUIRED(VERSION 3.3), below what CMake 4
# accepts, and lcgcmake's devkey pins the same version.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DBUILD_TESTING=OFF \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
