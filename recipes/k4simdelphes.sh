package: k4simdelphes
description: Key4hep Delphes fast simulation wrapper
version: "00.09"
tag: "v00-09"
source: https://github.com/key4hep/k4SimDelphes.git
requires:
  - CMake
  - k4fwcore
  - delphes
  - pythia8
  - hepmc3
  - evtgen
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --root-inc"
##############################
function Configure() {
  # Delphes' FindDelphes.cmake needs $DELPHES_DIR (the build env exports
  # DELPHES_ROOT; the delphes modulefile setenv only applies at runtime). Map it
  # so the bundled TrackCovariance headers resolve.
  export DELPHES_DIR="${DELPHES_ROOT}"
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=${CXXSTD:-20} \
    -DBUILD_TESTING=OFF \
    -DPYTHIA8_ROOT_DIR="${PYTHIA8_ROOT}" \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
function PostInstall() {
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" <<'EoF'
setenv K4SIMDELPHES $PKG_ROOT/share/k4SimDelphes
EoF
  # Python modules: python/ (Gaudi < v41 style) or site-packages (Gaudi >= v41, bindings)
  for _d in "$INSTALLROOT"/python "$INSTALLROOT"/lib*/python*/site-packages; do
    if [ -d "$_d" ]; then echo "prepend-path PYTHONPATH \$PKG_ROOT/${_d#$INSTALLROOT/}" >> "$INSTALLROOT/etc/modulefiles/$PKGNAME"; fi
  done
}
