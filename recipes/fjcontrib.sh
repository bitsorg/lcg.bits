package: fjcontrib
description: FastJet contrib package collection of add-on jet tools
version: "1.102"
source: https://github.com/fjcontrib/fjcontrib.git
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - fastjet
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-2.0-or-later
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # -fPIC (as lcgcmake): the static contrib libs are linked into shared libraries
  # (LHCb Rec's FindFJContrib takes lib/*.a); only fragile-shared adds it itself.
  ./configure --prefix=$INSTALLROOT --fastjet-config=${FASTJET_ROOT}/bin/fastjet-config \
              CXXFLAGS="-O2 -Wall -g -fPIC"
}
function Make() {
  # Build the static contrib libs plus the "fragile" shared library. Rivet links
  # -lfastjetcontribfragile, so the shared variant must exist; the default `make`
  # only produces the static lib.
  make ${JOBS:+-j $JOBS}
  make fragile-shared
}
function MakeInstall() {
  make install
  make fragile-shared-install
}
