package: blas
description: Basic Linear Algebra Subprograms reference implementation
version: "0.3.34"
source: https://github.com/xianyi/OpenBLAS.git
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/OpenBLAS-%(version)s.tar.gz
requires:
  - CMake
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - cpe:2.3:a:openblas_project:openblas:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib --pkgconfig"
##############################
# macOS: OpenBLAS' arm64 kernels need a deployment target of 11 or later;
# lcgcmake sets the same. No effect on Linux.
bits_is_macos && export MACOSX_DEPLOYMENT_TARGET=11.0
##############################
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
    -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DBUILD_SHARED_LIBS=ON
}
function Make() {
  # Mirror lcgcmake TARGET selection: HASWELL on RHEL>=9/el9+, ARMV8 on aarch64,
  # NEHALEM elsewhere.  Explicit TARGET avoids OpenBLAS auto-detection surprises.
  case "$(uname -m)" in
    aarch64|arm64) _blas_target=ARMV8 ;;
    x86_64)
      _os_ver=$(. /etc/os-release 2>/dev/null && echo "${VERSION_ID%%.*}" || echo 0)
      [ "${_os_ver}" -ge 9 ] 2>/dev/null && _blas_target=HASWELL || _blas_target=NEHALEM ;;
    *) _blas_target="" ;;
  esac
  cmake --build "$BITS_CMAKE_BUILD" -- ${CMAKE_OPTIONS} ${JOBS:+-j$JOBS} \
    ${_blas_target:+TARGET=${_blas_target}} BIGNUMA=1 NO_AFFINITY=1
  cmake --build "$BITS_CMAKE_BUILD" --target test || true
  unset _blas_target _os_ver
}
