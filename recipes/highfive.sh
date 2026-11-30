package: highfive
description: HighFive header-only C++ HDF5 interface library
version: "3.3.0"
source: https://github.com/BlueBrain/HighFive
tag: "v%(version)s"
sources:
  # The tarball capitalises the name, so %(name)s does not fit.
  - https://lcgpackages.web.cern.ch/tarFiles/sources/HighFive-%(version)s.tar.gz
requires:
  - CMake
  - Boost
  - hdf5
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSL-1.0
patches:
  - highfive-2.10.1.patch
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
    -DCMAKE_CXX_FLAGS="$CXXFLAGS" \
    -DHIGHFIVE_EXAMPLES=FALSE \
    -DHIGHFIVE_UNIT_TESTS=FALSE
}
