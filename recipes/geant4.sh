package: Geant4
description: Geant4 Monte Carlo particle transport simulation toolkit
version: "11.5.0"
source: https://github.com/Geant4/geant4
mem_per_job: 1500
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/geant4.%(version)s.tar.gz
requires:
  - CMake
  - XercesC
  - expat
  - Python
  - Boost
  - clhep
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-Geant4-SL-1.0
acknowledgment: "Includes software developed by Members of the Geant4 Collaboration (http://cern.ch/geant4)."
prepend_path:
  ROOT_INCLUDE_PATH:
    - "$GEANT4_ROOT/include/Geant4"
    - "$GEANT4_ROOT/include"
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
    -DCMAKE_CXX_FLAGS="-fPIC" \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DGEANT4_USE_GDML=ON \
    -DXERCESC_ROOT_DIR="${XercesC_ROOT}" \
    -DGEANT4_USE_SYSTEM_CLHEP=ON \
    -DGEANT4_USE_G3TOG4=ON \
    -DGEANT4_INSTALL_DATA=ON \
    -DGEANT4_ENABLE_TESTING=OFF \
    -DBUILD_SHARED_LIBS=ON \
    -DGEANT4_INSTALL_EXAMPLES=OFF \
    -DGEANT4_BUILD_MULTITHREADED=OFF \
    -DGEANT4_BUILD_TLS_MODEL=global-dynamic \
    -DGEANT4_BUILD_CXXSTD="${CXXSTD:-20}"
}
# Its tests: basic examples built against the installed Geant4 and run in batch, only
# for bits build --run-tests and after the install, so that a build without them is
# unchanged. (The release has no tests/; GEANT4_ENABLE_TESTING tests the build tree.)
function UnitTest() {
  [ -n "${BITS_RUN_TESTS:-}" ] && [ -n "${_G4_INSTALLED:-}" ] || return 0
  local t="$BUILDDIR/smoke"
  rm -rf "$t" && mkdir -p "$t/src" &&
  cat > "$t/src/CMakeLists.txt" << 'SMOKE' &&
cmake_minimum_required(VERSION 3.16)
project(Geant4Smoke CXX)
enable_testing()
add_subdirectory(${G4_EXAMPLES}/basic/B1 B1)
add_subdirectory(${G4_EXAMPLES}/basic/B4/B4a B4a)
add_test(NAME exampleB1 COMMAND exampleB1 exampleB1.in WORKING_DIRECTORY ${CMAKE_BINARY_DIR}/B1)
add_test(NAME exampleB4a COMMAND exampleB4a -m exampleB4.in WORKING_DIRECTORY ${CMAKE_BINARY_DIR}/B4a)
SMOKE
  cmake -S "$t/src" -B "$t/build" -DGeant4_DIR="$INSTALLROOT/lib/cmake/Geant4" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
    -DG4_EXAMPLES="$BITS_CMAKE_SRC/examples" -DCMAKE_BUILD_TYPE=Release &&
  cmake --build "$t/build" -- ${JOBS:+-j$JOBS} &&
  ( . "$INSTALLROOT/bin/geant4.sh" &&
    ctest --test-dir "$t/build" ${JOBS:+-j$JOBS} --output-on-failure --no-tests=error \
      --timeout "${BITS_TEST_TIMEOUT:-1500}" ${BITS_TEST_RESULTS:+--output-junit "$BITS_TEST_RESULTS/junit.xml"} )
}
function PostInstall() {
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" << 'MODEOF'
prepend-path ROOT_INCLUDE_PATH $PKG_ROOT/include/Geant4
prepend-path ROOT_INCLUDE_PATH $PKG_ROOT/include
MODEOF

  _G4_INSTALLED=1 _UnitTest   # its tests, after the install (UnitTest)
}
