package: mcfm
description: MCFM Monte Carlo for FeMtobarn processes (NLO parton-level)
version: "10.3.atlas"
tag: "10.3.atlas"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/MCFM-10.3.tar.gz
requires:
  - CMake
  - lhapdf
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-MCFM
# Redistribution cleared: ATLAS, LHCb and CMS already distribute it on CVMFS (2026-10-19).
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# handyG and qd, built as sub-projects, declare a cmake_minimum_required below the
# floor CMake 4 accepts. Export, not -D: a nested cmake never sees -D.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
##############################
# macOS: not ported (qcdloop needs GCC quadmath vs libc++ for CXX_Interface). Gated
# off to an empty package; consumers gate "mcfm:(?!osx)".
##############################
function Configure() {
  bits_is_macos && { mkdir -p "${INSTALLROOT}"; return 0; }
  # mcfm links GCC-Toolchain-built libLHAPDF.so (newer GLIBCXX/CXXABI), so put the
  # toolchain's libstdc++ on the link line or ld resolves against the older system one
  # (undefined-reference link failure). lib64 then lib for either multilib layout.
  local _ld=()
  if [ -n "${GCC_TOOLCHAIN_ROOT:-}" ]; then
    _ld+=(-DCMAKE_EXE_LINKER_FLAGS="-L${GCC_TOOLCHAIN_ROOT}/lib64 -L${GCC_TOOLCHAIN_ROOT}/lib")
    _ld+=(-DCMAKE_SHARED_LINKER_FLAGS="-L${GCC_TOOLCHAIN_ROOT}/lib64 -L${GCC_TOOLCHAIN_ROOT}/lib")
  fi
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -Duse_internal_lhapdf=OFF \
    -Dlhapdf_include_path="${LHAPDF_ROOT}/include" \
    -Dwith_library=ON \
    "${_ld[@]}"
}
function Make() {
  # macOS: gated off (see above).
  bits_is_macos && return 0
  # handyG (a CMake sub-project) has a Fortran-module race: under parallel make,
  # gpl_module.f compiles before maths_functions.mod is written. Build handyG (+qd)
  # serially, then the rest with full -j; if 'handyg' is unavailable, build serially.
  if cmake --build "$BITS_CMAKE_BUILD" --target handyg -- -j1; then
    cmake --build "$BITS_CMAKE_BUILD" -- ${CMAKE_OPTIONS} ${JOBS:+-j$JOBS}
  else
    echo "bits: 'handyg' target unavailable; falling back to a full serial build" >&2
    cmake --build "$BITS_CMAKE_BUILD" -- ${CMAKE_OPTIONS} -j1
  fi
}
function MakeInstall() {
  # macOS: gated off (see above).
  bits_is_macos && return 0
  cmake --install "$BITS_CMAKE_BUILD"
}
function PostInstall() {
  # macOS: gated off (see above).
  bits_is_macos && return 0
  # MCFM's cmake install doesn't expose the lib/headers as consumers expect (Sherpa's
  # FindMCFM wants MCFM/CXX_Interface.h and a lib named mcfm/MCFM). Install headers
  # under include/MCFM and the lib under both names; libmcfm.so is in $BITS_CMAKE_BUILD, headers in $BITS_CMAKE_SRC.
  mkdir -p "${INSTALLROOT}/include" "${INSTALLROOT}/lib"
  [ -d "$BITS_CMAKE_SRC/src/Inc/MCFM" ] && cp -rf "$BITS_CMAKE_SRC/src/Inc/MCFM" "${INSTALLROOT}/include/"
  local _lib
  _lib="$(find "$BITS_CMAKE_BUILD" "${INSTALLROOT}/lib" -name 'libmcfm.so' -print -quit 2>/dev/null)"
  if [ -n "${_lib}" ]; then
    cp -f "${_lib}" "${INSTALLROOT}/lib/libmcfm.so"
    cp -f "${_lib}" "${INSTALLROOT}/lib/libMCFM.so"
  fi
}
