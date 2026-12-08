package: ggxy
description: ggxy gluon-initiated top-loop cross sections (gg -> HH, ZH) at NLO QCD
version: "20260717_9edd1d5"
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - Boost
  - eigen
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-only
patches:
  - "ggxy-20260717_9edd1d5.patch:version=20260717_9edd1d5 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--lib --inc --cmake"
##############################
function Configure() {
  # As lcgcmake: form factors only, no ggZH (what compilebox needs).
  # ggxyConfig.cmake goes to lib/cmake, where compilebox looks for it.
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
    -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_CXX_STANDARD="${CXXSTD:-20}" \
    -DonlyFF=ON \
    -DggZH=OFF \
    -DBOOST_ROOT="${BOOST_ROOT}" \
    -DGGXYINC="${BOOST_ROOT}/include"
}
