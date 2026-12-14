package: lcg-stack-test
version: "1"
description: LCG's stack test - PyROOT, RDataFrame with numpy, an ACLiC-compiled ROOT macro and Geant4's data sets (bits build --run-tests)
requires:
  - ROOT
  - Geant4
  - numpy
build_requires:
  - bits-recipe-tools
  - CMake
  - "GCC-Toolchain:(?!osx)"   # ROOT's libstdc++ and ACLiC's c++, also when ROOT is reused
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include BitsRecipe)
##############################
MODULE_OPTIONS="--none"
##############################
function Prepare() { true; }   # no sources: the stack it tests is its requirements

# Under bits build --run-tests only, offline: ROOT from Python and from a macro compiled
# by ACLiC (the stack's compiler and headers), RDataFrame into numpy, and Geant4's data
# sets (geant4-config --check-datasets: 1 when one is missing); each a ctest test, the
# Python ones as scripts (ctest splits a command's arguments at semicolons). Its hash changes with any package of the stack,
# so it is tested again whenever one does.
function UnitTest() {
  [ -n "${BITS_RUN_TESTS:-}" ] || return 0
  mkdir -p stack && cat > stack/pyroot.py << 'PYROOT' &&
import ROOT
h = ROOT.TH1F("h", "", 10, 0, 1)
h.FillRandom("gaus", 100)
assert h.GetEntries() == 100, h.GetEntries()
PYROOT
  cat > stack/rdf.py << 'RDF' &&
import ROOT, numpy
x = ROOT.RDataFrame(100).Define("x", "(double)rdfentry_").AsNumpy(["x"])["x"]
assert isinstance(x, numpy.ndarray) and x.sum() == 4950, x
RDF
  cat > stack/fit.C << 'MACRO' &&
#include "TF1.h"
#include "TH1D.h"
#include "TRandom3.h"
#include "TSystem.h"
void fit() {
  TRandom3 r(1);
  TH1D h("h", "", 50, -5, 5);
  for (int i = 0; i < 10000; ++i) h.Fill(r.Gaus(0, 1));
  h.Fit("gaus", "Q0");
  double sigma = h.GetFunction("gaus")->GetParameter(2);
  gSystem->Exit(sigma > 0.95 && sigma < 1.05 ? 0 : 1);   // root -q's own exit code says less
}
MACRO
  cat > stack/CMakeLists.txt << 'STACK' &&
cmake_minimum_required(VERSION 3.16)
project(LcgStackTest NONE)
enable_testing()
add_test(NAME PyROOT COMMAND python ${CMAKE_SOURCE_DIR}/pyroot.py)
add_test(NAME RDataFrameNumpy COMMAND python ${CMAKE_SOURCE_DIR}/rdf.py)
add_test(NAME ACLiCMacro COMMAND root -b -l -q ${CMAKE_SOURCE_DIR}/fit.C+)
add_test(NAME Geant4Datasets COMMAND geant4-config --check-datasets)
STACK
  cmake -S stack -B stack/build &&
  ctest --test-dir stack/build --output-on-failure --no-tests=error --timeout "${BITS_TEST_TIMEOUT:-1500}" \
    ${BITS_TEST_RESULTS:+--output-junit "$BITS_TEST_RESULTS/junit.xml"}
}
