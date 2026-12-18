package: CMake
description: Cross-platform build system generator
version: "4.4.3"
sbom: tool
source: https://gitlab.kitware.com/cmake/cmake
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/cmake-%(version)s.tar.gz
requires:
  - OpenSSL
prefer_system_check: |
  verge() { [[  "$1" = "$(echo -e "$1\n$2" | sort -V | head -n1)" ]]; }
  verle() { [[  "$1" = "$(echo -e "$1\n$2" | sort -V -r | head -n1)" ]]; }
  current_version=$(cmake --version | sed -e 's/.* //' | cut -d. -f1,2,3)
  # $current_version must stay unquoted: `cmake --version` prints three lines, so
  # the value carries newlines and word-splitting is what feeds sort -V a single
  # version. Quoting it makes the check fail for every version.
  # bits prepends REQUESTED_VERSION, so the bounds follow version: on their own.
  # Accept a system cmake of the same major that is at least what we pin.
  type cmake && verge "$REQUESTED_VERSION" $current_version \
             && verle "${REQUESTED_VERSION%%.*}.99.99" $current_version

build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin"
##############################
# CMake must be built with its own bootstrap script (no `cmake` exists yet), so
# override the build steps to bootstrap + make. Build out-of-source from
# $SOURCEDIR so Prepare is a no-op (avoids copied headers colliding with build/).
function Prepare() { :; }

function Configure() {
  cat > build-flags.cmake <<EOF
SET(BUILD_TESTING OFF)
# ccmake's Curses dialog is not needed and drags in curses/tinfo.
SET(BUILD_CursesDialog FALSE CACHE BOOL "" FORCE)
EOF
  "$SOURCEDIR/bootstrap" --prefix="$INSTALLROOT" \
                         --init=build-flags.cmake \
                         ${JOBS:+--parallel=$JOBS}
}

function Make()        { make ${JOBS:+-j$JOBS}; }
function MakeInstall() { make install/strip; }
# No ctest to run: testing is off above, and a package's own bin is not on PATH
# at its own test step, so CMakeRecipe would not find ctest either.
function UnitTest()    { :; }
