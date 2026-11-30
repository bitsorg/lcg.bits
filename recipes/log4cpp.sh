package: log4cpp
description: Log4cpp flexible C++ logging library (port of Log4j)
version: "1.1.4"
source: https://github.com/log4cpp/log4cpp
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/%(name)s-%(version)s.tar.gz
requires:
  - CMake
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-2.1-or-later
patches:
  - log4cpp-1.1.4.patch
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # log4cpp's CMakeLists.txt has no cmake_minimum_required at all, which CMake 4
  # rejects (CMP0000). Supply one in the private source copy; guarded so it stays
  # correct if upstream ever adds the command.
  grep -qiE '^[[:space:]]*cmake_minimum_required' "$BITS_CMAKE_SRC/CMakeLists.txt" ||
    sed -i '1i cmake_minimum_required(VERSION 3.5)' "$BITS_CMAKE_SRC/CMakeLists.txt"
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DBUILD_SHARED_LIBS=ON
}
