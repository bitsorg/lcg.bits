package: sherpa
description: Sherpa multi-purpose Monte Carlo event generator
version: "3.0.5"
source: https://gitlab.com/sherpa-team/sherpa
mem_per_job: 1500
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/sherpa-v%(version)s.tar.gz
requires:
  - CMake
  - Python
  - swig
  - openloops
  - pythia8
  - rivet
  - ROOT
  - lhapdf
  - libzip
  # mcfm is not yet ported to macOS (qcdloop needs GCC quadmath); gate the edge
  # so Linux still requires it and osx doesn't. See mcfm.sh.
  - "mcfm:(?!osx)"
  - hepmc3
  - fastjet
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
patches:
  # AddOns/Python/*.i call PyString_FromString / PyInt_FromLong, Python 2 C-API
  # that does not exist on 3.14 -- and this recipe builds the bindings
  # (SHERPA_ENABLE_PYTHON=ON). Same patch lcgcmake ships.
  # Also 3.0.4, which ATLAS pins (_ATLAS_10): the same calls, the patch applies.
  - "sherpa-3.0.5.patch:version=3.0.5 || version=3.0.4 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# Sherpa builds Python bindings with SWIG; set SWIG/SWIG_LIB at recipe scope. Prefer
# the relocated tree for SWIG_LIB (`swig -swiglib` reports the gone build path on
# Linux too), with the binary as the system-swig fallback.
export SWIG="${SWIG_ROOT:+${SWIG_ROOT}/bin/swig}"
export SWIG="${SWIG:-$(command -v swig || true)}"
export SWIG_LIB="$(bits_swig_lib)"
##############################
function Configure() {
  # Sherpa 3.x switched autotools->CMake; flags mirror lcgcmake's sherpa>=3 (C++17 even on
  # a C++20 stack). MCFM is gated off on macOS, so disable it when MCFM_ROOT is unset; on
  # Linux MCFM_ROOT is set -> _mcfm=ON.
  local _mcfm=OFF; [ -n "${MCFM_ROOT:-}" ] && _mcfm=ON
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DSHERPA_ENABLE_TESTING=OFF \
    -DSHERPA_ENABLE_MANUAL=OFF \
    -DSHERPA_ENABLE_LHOLE=ON \
    -DSHERPA_ENABLE_LHAPDF=ON \
    -DSHERPA_ENABLE_OPENLOOPS=ON \
    -DSHERPA_ENABLE_PYTHIA8=ON \
    -DSHERPA_ENABLE_PYTHON=ON \
    -DPython_ROOT_DIR="${PYTHON_ROOT}" \
    -DPython_EXECUTABLE="${PYTHON_ROOT}/bin/python3" \
    -DSHERPA_ENABLE_RIVET=ON \
    -DSHERPA_ENABLE_ROOT=ON \
    -DSHERPA_ENABLE_UFO=ON \
    -DSHERPA_ENABLE_BINRELOC=ON \
    -DSHERPA_ENABLE_ANALYSIS=ON \
    -DSHERPA_ENABLE_EWSUD=ON \
    -DSHERPA_ENABLE_MCFM=$_mcfm \
    ${MCFM_ROOT:+-DMCFM_ROOT_DIR="${MCFM_ROOT}"} \
    -DSHERPA_ENABLE_HEPMC3=ON \
    -DSHERPA_ENABLE_HEPMC3_ROOT=ON
}
function PostInstall() {
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" << 'EOF'
setenv SHERPA_INSTALL_PATH $PKG_ROOT/lib/SHERPA-MC
setenv SHERPA_SHARE_PATH $PKG_ROOT/share/SHERPA-MC
EOF
}
