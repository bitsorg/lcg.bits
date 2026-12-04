package: pandoramonitoring
description: PandoraMonitoring ROOT-based visualization for Pandora
version: "05.00.00"
source: https://github.com/PandoraPFA/PandoraMonitoring
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - ROOT
  - pandorasdk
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
function Configure() {
  # -Werror is a target compile option, which -Wno-error in CMAKE_CXX_FLAGS cannot
  # override: drop it from the private source copy.
  perl -i -ne 'print unless /^\s*-Werror\s*$/' "$BITS_CMAKE_SRC/CMakeLists.txt"
  ! grep -q -- '-Werror' "$BITS_CMAKE_SRC/CMakeLists.txt" || { echo "-Werror left in CMakeLists.txt" >&2; return 1; }
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DBUILD_TESTING=OFF \
    -DCMAKE_MODULE_PATH="${PANDORAPFA_ROOT}/cmakemodules"
}
