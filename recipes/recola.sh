package: recola
description: RECOLA recursive one-loop amplitude generator
version: "2.3.0"
mem_per_job: 1024
tag: "2.3.0"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/recola2-%(version)s.tar.gz
requires:
  - CMake
  - collier
  - recola_SM
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
patches:
  - "recola-2.3.0.patch:version=2.3.0"
  - "recola-2.2.4.atlas1.patch:version=2.2.4.atlas1"
  - "recola-2.2.4.atlas1-cmake4.patch:version=2.2.4.atlas1"   # 2.8.12 minimum: CMake 4 refuses
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # project(recola Fortran C CXX) resolves Fortran first, without the C compiler's
  # directory as a hint, so CMake's name order finds the system /usr/bin/f95 before
  # the toolchain's gfortran — and recola_SM's .mod files (GCC 15) won't load.
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_Fortran_COMPILER="$(command -v gfortran)" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -Dcollier_path="${COLLIER_ROOT}/lib" \
    -Dmodel=SM \
    -Dmodelfile_path="${RECOLA_SM_ROOT}/lib/cmake" \
    -Dwith_python3=ON \
    -Dstatic=OFF \
    -DCMAKE_VERBOSE_MAKEFILE=ON \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
}
