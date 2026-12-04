package: aprilcontent
description: APRILContent Pandora algorithms for highly granular calorimeters
version: "4.0.0"
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - pandorapfa
  - pandorasdk
  - pandoramonitoring
  - ROOT
  - Boost
  - armadillo
  - mlpack
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
patches:
  # lcgcmake's: CMake 3.10 minimum, Pandora 5 imported targets, no LibDeps file.
  - "aprilcontent-4.0.0.patch:version=4.0.0 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # mlpack is found with pkg-config; its mlpack.pc is in lib or lib64.
  export PKG_CONFIG_PATH="${MLPACK_ROOT}/lib64/pkgconfig:${MLPACK_ROOT}/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD="${CXXSTD:-20}" \
    -DPANDORA_MONITORING=ON \
    -DCMAKE_MODULE_PATH="${PANDORAPFA_ROOT}/cmakemodules"
}
