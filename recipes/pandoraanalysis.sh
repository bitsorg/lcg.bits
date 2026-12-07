package: pandoraanalysis
description: PandoraAnalysis validation for Pandora PFA
version: "02.00.01"
tag: "v02-00-01"
source: https://github.com/PandoraPFA/LCPandoraAnalysis.git
requires:
  - CMake
  - ilcutil
  - marlin
  - marlinutil
  - ROOT
  - DD4hep
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# 02.00.01 declares CMAKE_MINIMUM_REQUIRED(VERSION 2.8.2), below what CMake 4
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
