package: lccontent
description: LCContent Pandora reconstruction algorithms for linear colliders
version: "03.02.00"
source: https://github.com/PandoraPFA/LCContent
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - pandorapfa
  - pandorasdk
  - pandoramonitoring
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
patches:
  # The installed LCContentConfig.cmake does not declare its PandoraMonitoring
  # dependency, so a consumer's find_package(LCContent) misses it.
  - "lccontent-03.02.00.patch:version=03.02.00 && strip=0"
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
    -DBUILD_TESTING=OFF \
    -DPANDORA_MONITORING=ON \
    -DCMAKE_MODULE_PATH="${PANDORAPFA_ROOT}/cmakemodules" \
    -DCMAKE_CXX_FLAGS="-Wno-error"
  # PandoraPFA's config-file macro uses legacy export_library_dependencies(), which
  # writes <PKG>LibDeps.cmake in cmake's working dir (the source copy) while the
  # install rule expects it in the binary dir. Move it there.
  cp "$BITS_CMAKE_SRC"/*LibDeps.cmake "$BITS_CMAKE_BUILD"/ 2>/dev/null || true
}
