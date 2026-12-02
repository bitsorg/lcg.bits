package: GitCondDB
description: Git-based conditions/calibration database library
version: "0.2.2"
source: https://gitlab.cern.ch/lhcb/GitCondDB
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - libgit2
  - fmt
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
patches:
  # fmt 11 took fmt::format out of fmt/core.h (it is now an opt-in via
  # FMT_DEPRECATED_HEAVY_CORE); DBImpl.h has to include fmt/format.h. Same patch
  # lcgcmake ships, version-gated so it cannot go stale silently.
  - "GitCondDB-0.2.2.patch:version=0.2.2 && strip=0"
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
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_BUILD_TYPE=Release \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"}
}
