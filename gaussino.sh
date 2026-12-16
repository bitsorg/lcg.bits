package: Gaussino
description: The experiment-independent Gaudi simulation framework Gauss builds on
version: "%(tag_basename)s"
tag: "v3r0"   # Gaussino 3.0
source: https://gitlab.cern.ch/Gaussino/Gaussino.git
requires:
  # GaussinoDependencies.cmake. DD4hep and DD4hepDDG4 come with USE_DD4HEP, the
  # Run 3 geometry. GaussinoExtLibs is NOT one: Gaussino 3.0 dropped it
  # (CHANGELOG, Gaussino!181) and builds against HepMC3 directly.
  - Gaudi
  - LHCb
  - Geant4
  - DD4hep
  - DD4hepDDG4
  - hepmc3
  - pythia8
build_requires:
  - lhcb-toolchains
  - "GCC-Toolchain:(?!osx)"
  - bits-recipe-tools
  - CMake
  - ninja
  # gaudi_add_pytest, unguarded in Sim/MCCollector, Sim/ParallelGeometry, Sim/SimTools
  - pytest
license: Apache-2.0
# What its modulefile adds (PostInstall), for the build environment too (init.sh):
# a package built or tested on it sees what bits enter gives.
prepend_path:
  PYTHONPATH: "$GAUSSINO_ROOT/python"
  ROOT_INCLUDE_PATH: "$GAUSSINO_ROOT/include"
---
#!/bin/bash -e
. $(bits-include CMakeRecipe)
MODULE_OPTIONS="--bin --lib --cmake"

function Configure() {
  # GSINO_USE_TORCH and GSINO_USE_ONNXRUNTIME default ON upstream and would make
  # torch, BLAS and onnxruntime required; off here until someone wants the ML
  # extensions. First recipe here to need Fortran (project LANGUAGES CXX Fortran).
  # with BUILD_TESTING=OFF its CMakeLists use test targets Gaudi never creates.
  env -u CMAKE_BUILD_TYPE cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" -G Ninja \
    -DCMAKE_TOOLCHAIN_FILE="$LCG_TOOLCHAINS_DIR/bits-toolchain.cmake" \
    -DLCG_PLATFORM="${LCG_PLATFORM:-$EFFECTIVE_ARCHITECTURE}" \
    -DCMAKE_INSTALL_PREFIX="$INSTALLROOT" \
    -DUSE_DD4HEP=ON \
    -DGSINO_USE_TORCH=OFF -DGSINO_USE_ONNXRUNTIME=OFF \
    -DBUILD_TESTING=ON
}

function PostInstall() {
  cat >> "$MODULEFILE" <<EoF
prepend-path PYTHONPATH        \$PKG_ROOT/python
prepend-path ROOT_INCLUDE_PATH \$PKG_ROOT/include
prepend-path GAUDI_PLUGIN_PATH \$PKG_ROOT/lib
EoF
}
