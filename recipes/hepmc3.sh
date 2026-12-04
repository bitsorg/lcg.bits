package: hepmc3
description: HepMC3 Monte Carlo event record library
version: "3.3.1"
source: https://gitlab.cern.ch/hepmc/HepMC3
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/HepMC3-%(version)s.tar.gz
requires:
  - CMake
  - ROOT
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-2.1-only
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib --root-inc"
##############################
function Configure() {
  # Install the Python bindings under this package's INSTALLROOT, not the
  # interpreter's own site-packages (read-only on CVMFS). HepMC3 keys the
  # destination on the two-digit version, so take it from the bits Python
  # (ROOT's PYTHON_ROOT), not the empty lcgcmake CMake variables. macOS also
  # pins the interpreter, or find_package(Python) picks Homebrew's (EPERM).
  local _pyexe="${PYTHON_ROOT}/bin/python3" _pyver _pynodot _py=()
  _pyver=$("$_pyexe" -c 'import sys;print("%d.%d"%sys.version_info[:2])' 2>/dev/null)
  [ -z "$_pyver" ] && _pyver=$(basename "$(ls -d "${PYTHON_ROOT}"/lib/python3.* 2>/dev/null | head -1)" | sed 's/python//')
  _pynodot=${_pyver//./}
  if bits_is_macos; then
    _py+=(-DPython_EXECUTABLE="${_pyexe}" -DPython3_EXECUTABLE="${_pyexe}")
  fi
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DROOT_DIR="${ROOT_ROOT}" \
    -DHEPMC3_INSTALL_INTERFACES=ON \
    -DHEPMC3_Python_SITEARCH${_pynodot}="$INSTALLROOT/lib/python${_pyver}/site-packages" \
    -DHEPMC3_PYTHON_VERSIONS="${_pyver}" \
    "${_py[@]}"
}
