package: Geant4-test
version: "11.5.0"   # Geant4's examples, as geant4.sh's version (any 11.x installed works)
description: Geant4's test - its basic examples B1 and B4a built against the installed Geant4 and run in batch (bits build --run-tests)
source: https://github.com/Geant4/geant4
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/geant4.%(version)s.tar.gz
requires:
  - Geant4
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
  - CMake
license: LicenseRef-Geant4-SL-1.0
---
#!/bin/bash -e
##############################
. $(bits-include BitsRecipe)
##############################
MODULE_OPTIONS="--none"
##############################
function Prepare() { true; }   # the examples are read from $SOURCEDIR, not copied

# Under bits build --run-tests only, offline: examples B1 and B4/B4a built against the
# installed Geant4 (Geant4_DIR) and run in batch with its data sets (geant4.sh), each a
# ctest test. Its hash changes with Geant4's, so it is tested again whenever Geant4
# changes; Geant4 itself is not rebuilt for it.
function UnitTest() {
  [ -n "${BITS_RUN_TESTS:-}" ] || return 0
  mkdir -p tests/src && cat > tests/src/CMakeLists.txt << 'TESTS' &&
cmake_minimum_required(VERSION 3.16)
project(Geant4Test CXX)
enable_testing()
add_subdirectory(${G4_EXAMPLES}/basic/B1 B1)
add_subdirectory(${G4_EXAMPLES}/basic/B4/B4a B4a)
add_test(NAME exampleB1 COMMAND exampleB1 exampleB1.in WORKING_DIRECTORY ${CMAKE_BINARY_DIR}/B1)
add_test(NAME exampleB4a COMMAND exampleB4a -m exampleB4.in WORKING_DIRECTORY ${CMAKE_BINARY_DIR}/B4a)
TESTS
  cmake -S tests/src -B tests/build -DGeant4_DIR="${GEANT4_ROOT:?}/lib/cmake/Geant4" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
    -DG4_EXAMPLES="$SOURCEDIR/examples" -DCMAKE_BUILD_TYPE=Release &&
  cmake --build tests/build -- ${JOBS:+-j$JOBS} &&
  ( . "$GEANT4_ROOT/bin/geant4.sh" &&
    ctest --test-dir tests/build ${JOBS:+-j$JOBS} --output-on-failure --no-tests=error \
      --timeout "${BITS_TEST_TIMEOUT:-1500}" ${BITS_TEST_RESULTS:+--output-junit "$BITS_TEST_RESULTS/junit.xml"} )
}
