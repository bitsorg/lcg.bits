package: DD4hepDDG4
description: LHCb's DDG4 build of DD4hep, which Gaussino's geometry and transport use
version: "%(short_hash)s"
# No release tag: the project carries only nightly ones (testing/lhcb-gaudi-head/
# NNNN, lhcb-gaussino/NNNN, u2-tdr/N), and its default branch is
# lhcb-lcg-dev3lhcb, so pin a commit as lhcb-toolchains does and bump it on purpose.
tag: "21f38a7deb66b49840c0c1a5f4e5d1f0f9b71b56"   # lhcb-lcg-dev3lhcb of 2026-09-12
source: https://gitlab.cern.ch/Gaussino/DD4hepDDG4.git
requires:
  # lhcbproject.yml. DD4hep is found, not linked: its version picks the branch
  # of the DD4hep the build clones (see the note in Configure).
  - DD4hep
  - Geant4
build_requires:
  - lhcb-toolchains
  - "GCC-Toolchain:(?!osx)"
  - bits-recipe-tools
  - CMake
  - ninja
  # ExternalProject_Add clones DD4hep at build time; CMakeLists has find_package(Git REQUIRED)
  - git
license: Apache-2.0
# What its modulefile adds (PostInstall), for the build environment too (init.sh):
# a package built or tested on it sees what bits enter gives.
prepend_path:
  ROOT_INCLUDE_PATH: "$DD4HEPDDG4_ROOT/include"
---
#!/bin/bash -e
. $(bits-include CMakeRecipe)
MODULE_OPTIONS="--bin --lib --cmake"

function Configure() {
  # NOT hermetic: ExternalProject_Add clones gitlab.cern.ch/lhcb-core/mirrors/
  # DD4hep.git at build time, on a branch computed from the DD4hep it finds
  # (vXX-YY-lhcb). So the build needs the network, and bumping the DD4hep
  # version needs the matching branch to exist in that mirror.
  env -u CMAKE_BUILD_TYPE cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" -G Ninja \
    -DCMAKE_TOOLCHAIN_FILE="$LCG_TOOLCHAINS_DIR/bits-toolchain.cmake" \
    -DLCG_PLATFORM="${LCG_PLATFORM:-$EFFECTIVE_ARCHITECTURE}" \
    -DCMAKE_INSTALL_PREFIX="$INSTALLROOT" \
    -DBUILD_TESTING=OFF
}

function PostInstall() {
  cat >> "$MODULEFILE" <<EoF
prepend-path ROOT_INCLUDE_PATH \$PKG_ROOT/include
prepend-path GAUDI_PLUGIN_PATH \$PKG_ROOT/lib
EoF
}
