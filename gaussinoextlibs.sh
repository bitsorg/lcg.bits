package: GaussinoExtLibs
description: HepMC3 built the way Gaussino needs it, without the Python and ROOT I/O bindings
version: "%(tag_basename)s"
tag: "v1r1"   # GaussinoExtLibs 1.1
source: https://gitlab.cern.ch/Gaussino/GaussinoExtLibs.git
requires:
  # lhcbproject.yml. Not the pool's hepmc3: this builds its own from
  # Gaussino/HepMC3.git (tag official_patched) with HEPMC3_ENABLE_ROOTIO=OFF,
  # which the HepMC/HepMC3 namespace collision forces.
  - LHCb
  - Geant4
build_requires:
  - lhcb-toolchains
  - "GCC-Toolchain:(?!osx)"
  - bits-recipe-tools
  - CMake
  - ninja
  # ExternalProject_Add clones HepMC3 at build time
  - git
patches:
  # Upstream installs into ${CMAKE_SOURCE_DIR}/InstallArea/$ENV{BINARY_TAG} --
  # the build copy bits throws away, with BINARY_TAG unset here. Install into
  # CMAKE_INSTALL_PREFIX, as everything else does.
  - GaussinoExtLibs-1.1.patch
license: Apache-2.0
prepend_path:
  ROOT_INCLUDE_PATH: "$GAUSSINOEXTLIBS_ROOT/include"
---
#!/bin/bash -e
. $(bits-include CMakeRecipe)
MODULE_OPTIONS="--bin --lib --cmake"

function Configure() {
  # NOT hermetic: HepMC3 is cloned at build time (see patches:). USE_DD4HEP off
  # on purpose -- it would add a second DDG4 ExternalProject, duplicating
  # DD4hepDDG4 and pinned to DD4hep v01-29-patches.
  env -u CMAKE_BUILD_TYPE cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" -G Ninja \
    -DCMAKE_TOOLCHAIN_FILE="$LCG_TOOLCHAINS_DIR/bits-toolchain.cmake" \
    -DLCG_PLATFORM="${LCG_PLATFORM:-$EFFECTIVE_ARCHITECTURE}" \
    -DCMAKE_INSTALL_PREFIX="$INSTALLROOT" \
    -DUSE_DD4HEP=OFF \
    -DBUILD_TESTING=OFF
}

function PostInstall() {
  cat >> "$MODULEFILE" <<EoF
prepend-path ROOT_INCLUDE_PATH \$PKG_ROOT/include
EoF
}
