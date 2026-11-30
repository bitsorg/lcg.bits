package: zeromq
license: MPL-2.0
references:
  - cpe:2.3:a:zeromq:libzmq:%(version)s
description: ZeroMQ high-performance asynchronous messaging library
version: "4.3.5"
source: https://github.com/zeromq/libzmq
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - "GCC-Toolchain:(?!osx)"
build_requires:
  - "CMake"
  - ninja
  - bits-recipe-tools
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --cmake --pkgconfig"
##############################
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD"                          \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -G Ninja                            \
      `# 4.3.5 calls cmake_minimum_required(VERSION 2.8.12) at line 7, inside an` \
      `# if/else after project(); it is still the newest release, as lcgcmake has.` \
      -DCMAKE_POLICY_VERSION_MINIMUM=3.5  \
      -DENABLE_WS=OFF                     \
      -DBUILD_TESTS=OFF                   \
      -DCMAKE_INSTALL_LIBDIR=lib          \
      -DCMAKE_INSTALL_PREFIX=$INSTALLROOT
}
function Make() {
   # Build in the binary dir, not cwd: the out-of-source build tree (build.ninja)
   # lives under $BITS_CMAKE_BUILD, while cwd is the source copy.
   ninja -C "$BITS_CMAKE_BUILD" ${JOBS+-j $JOBS} install
}

function MakeInstall() {
   true
}

