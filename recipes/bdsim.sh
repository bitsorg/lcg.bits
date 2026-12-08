package: bdsim
description: Beam Delivery Simulation toolkit based on Geant4
version: "1.8.2"
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - Geant4
  - ROOT
  - Boost
  - clhep
  - yacc-like
  # macOS: parser needs bison >= 2.4 but system bison is Apple's 2.3; pull in bits bison on macOS only
  - "bison:osx"
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
patches:
  - "bdsim-1.8.2.patch:version=1.8.2 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # Neutralise copy_examples[/_no_git]() in CMakeLists: its ADD_CUSTOM_COMMAND is rejected by CMake >= 3.28
  # Edit the private copy, never SOURCES, which is mounted read-only. perl -i on
  # both platforms, as the Boost edit below already does: BSD sed -i needs a suffix.
  perl -i -pe 's/^[[:space:]]*copy_examples(_no_git)?\(\)/  message(STATUS "bits: examples copy skipped")/' \
    "${BITS_CMAKE_SRC}/CMakeLists.txt"
  # macOS: point find_package(BISON) at bits bison 3.8.2, not system /usr/bin/bison (Apple's 2.3)
  local _bison=()
  bits_is_macos && _bison+=(-DBISON_EXECUTABLE="${BISON_ROOT}/bin/bison")
  # Boost.System is header-only since 1.69 and bits Boost 1.91 ships no boost_system
  # component; bdsim uses only header-only Boost (histogram/format/variant), so drop
  # the compiled component from the find_package request.
  perl -i -pe 's/find_package\(Boost (\S+) REQUIRED COMPONENTS system\)/find_package(Boost $1 REQUIRED)/' \
    "${BITS_CMAKE_SRC}/cmake/Boost.cmake"
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DUSE_BOOST=ON \
    -DBUILD_TESTING=OFF \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
    "${_bison[@]}"
}
