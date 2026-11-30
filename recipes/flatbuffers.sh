package: flatbuffers
description: Memory-efficient cross-platform serialization library
version: "25.12.19"
source: https://github.com/google/flatbuffers
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - numpy
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
references:
  - cpe:2.3:a:google:flatbuffers:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --inc --cmake"
##############################
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DFLATBUFFERS_INSTALL=ON \
    -DFLATBUFFERS_BUILD_FLATLIB=ON \
    -DFLATBUFFERS_BUILD_FLATC=ON \
    -DFLATBUFFERS_BUILD_TESTS=OFF \
    `# These are compiler flags, not cmake's own -W<category> options, which` \
    `# CMake 4.4 validates and rejects. int-conversion is C-only in GCC.` \
    -DCMAKE_C_FLAGS="${CFLAGS:+$CFLAGS }-Wno-int-conversion -Wno-unused-but-set-variable" \
    -DCMAKE_CXX_FLAGS="${CXXFLAGS:+$CXXFLAGS }-Wno-unused-but-set-variable"
}
