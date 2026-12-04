package: sdhcalcontent
description: SDHCALContent Pandora algorithms for the semi-digital hadronic calorimeter
version: "1.0"
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - pandorapfa
  - pandorasdk
  - pandoramonitoring
  - ROOT
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
patches:
  # lcgcmake's: CMake 3.10 minimum, Pandora 5 imported targets, no LibDeps file.
  - "sdhcalcontent-1.0.patch:version=1.0 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # The stack's C++ standard; it also overrides the -std=c++11 its CMakeLists sets.
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD="${CXXSTD:-20}" \
    -DPANDORA_MONITORING=ON \
    -DCMAKE_MODULE_PATH="${PANDORAPFA_ROOT}/cmakemodules"
}
