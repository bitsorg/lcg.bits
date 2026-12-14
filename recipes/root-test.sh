package: root-test
version: "1"
description: ROOT's test - its own tutorials, in C++ and Python, run in batch against the installed ROOT (bits build --run-tests)
requires:
  - ROOT
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"   # ROOT's libstdc++ and cling's compiler, also when ROOT is reused
  - CMake
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include BitsRecipe)
##############################
MODULE_OPTIONS="--none"
##############################
function Prepare() { true; }   # no sources: ROOT installs its tutorials

# Under bits build --run-tests only, offline: tutorials ROOT installs, each a ctest test
# run in its build directory (they write their .root files there), in batch (ROOT_BATCH),
# any ROOT error failing it (gErrorAbortLevel in C++, the "Error in <" lines in Python). Its hash changes with ROOT's, so it is tested
# again whenever ROOT changes; ROOT itself is not rebuilt for it.
function UnitTest() {
  [ -n "${BITS_RUN_TESTS:-}" ] || return 0
  local tut
  tut=$(ls -d "${ROOT_ROOT:?}"/tutorials "$ROOT_ROOT"/share/doc/*/tutorials 2>/dev/null | head -1)
  [ -n "$tut" ] || { echo "no tutorials in $ROOT_ROOT" >&2; return 1; }
  mkdir -p tests && cat > tests/CMakeLists.txt << 'TESTS' &&
cmake_minimum_required(VERSION 3.16)
project(RootTest NONE)
enable_testing()
foreach(t hist/hist001_TH1_fillrandom.C analysis/dataframe/df001_introduction.C
          roofit/roofit/rf101_basics.C)
  get_filename_component(n ${t} NAME)
  add_test(NAME ${n} COMMAND root -b -l -q -e "gErrorAbortLevel = kError" ${TUT}/${t})
  set_tests_properties(${n} PROPERTIES ENVIRONMENT ROOT_BATCH=1)
endforeach()
foreach(t analysis/dataframe/df001_introduction.py roofit/roofit/rf101_basics.py)
  get_filename_component(n ${t} NAME)
  add_test(NAME ${n} COMMAND python ${TUT}/${t})
  set_tests_properties(${n} PROPERTIES ENVIRONMENT ROOT_BATCH=1 FAIL_REGULAR_EXPRESSION "Error in <")
endforeach()
TESTS
  cmake -S tests -B tests/build -DTUT="$tut" &&
  ctest --test-dir tests/build --output-on-failure --no-tests=error --timeout "${BITS_TEST_TIMEOUT:-1500}" \
    ${BITS_TEST_RESULTS:+--output-junit "$BITS_TEST_RESULTS/junit.xml"}
}
