package: guinea_pig
description: Guinea Pig beam-beam interaction simulation program
version: "1.2.2"
source: https://gitlab.cern.ch/clic-software/guinea-pig
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - fftw
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-GuineaPig
# Redistribution cleared: Key4hep already distributes it on CVMFS (2026-10-19).
patches:
  # Upstream adds the testing/ subdirectory unconditionally, so the
  # -DBUILD_TESTING=OFF the recipe already passes never reached it;
  # testing/CMakeLists.txt then asks for CMP0026 OLD and reads a target's
  # LOCATION, both removed in CMake 4. Same patch lcgcmake ships.
  - "guinea_pig-1.2.2.patch:version=1.2.2 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# Its cmake declares a cmake_minimum_required below the
# floor CMake 4 accepts. Export, not -D: a nested cmake never sees -D.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
##############################
function Configure() {
  # macOS: gridCPP.h uses the legacy `register` specifier, a hard error under
  # clang C++17 (gated by -Wregister); -Wno-register lets clang accept it.
  local _cxxflags=()
  bits_is_macos && _cxxflags=(-DCMAKE_CXX_FLAGS="-Wno-register")
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DBUILD_TESTING=OFF \
    -DFFTW3=ON \
    "${_cxxflags[@]}"
}
