package: forwardtracking
description: Forward tracking algorithm Marlin processor for ILC
version: "01.15"
tag: "v01-15"
source: https://github.com/iLCSoft/ForwardTracking.git
requires:
  - CMake
  - ilcutil
  - marlin
  - marlinutil
  - marlintrk
  - kitrack
  - kitrackmarlin
  - clhep
  - GSL
  - ROOT
  - raida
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
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DBUILD_TESTING=$([ -n "${BITS_RUN_TESTS:-}" ] && echo ON || echo OFF) \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
