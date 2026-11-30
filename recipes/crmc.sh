package: crmc
description: CRMC cosmic ray Monte Carlo interface package
version: "2.0.1p5"
tag: "2.0.1p5"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/crmc.v2.0.1.tar.gz
requires:
  - CMake
  - Boost
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-CRMC
# Redistribution cleared: ATLAS, LHCb and ALICE already distribute it on CVMFS (2026-10-19).
patches:
  # Version-gated: base p5 (-p1, a/ prefix) vs LHCb p6 (-p0). Same crmc 2.0.1 tarball.
  - "crmc-2.0.1p5.patch:version=2.0.1p5"
  - "crmc-2.0.1p6.lhcb.patch:version=2.0.1p6.lhcb && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# Its cmake declares a cmake_minimum_required below the
# floor CMake 4 accepts. Export, not -D: a nested cmake never sees -D.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
##############################
function Configure() {
  # macOS: the EPOS Fortran objects in CRMC's shared libraries reference sibling
  # model routines resolved only when CRMC loads them together; the two-level
  # namespace rejects undefined symbols at link, so allow them (dynamic_lookup).
  local _lf; _lf=$(bits_macos_undefined_ldflags)
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DBOOST_ROOT="${Boost_ROOT}" \
    -DBOOST_INCLUDE_DIR="${Boost_home_include}" \
    -DBoost_NO_SYSTEM_PATHS=TRUE \
    ${_lf:+-DCMAKE_SHARED_LINKER_FLAGS="$_lf"}
}
