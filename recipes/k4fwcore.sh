package: k4fwcore
description: Key4hep Gaudi-based core framework
version: "01.08"
tag: "v01-08"
source: https://github.com/key4hep/k4FWCore.git
requires:
  - CMake
  - ROOT
  - EDM4hep
  - Gaudi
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
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=${CXXSTD:-20} \
    -DBUILD_TESTING=OFF \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
function PostInstall() {
  # Python modules: python/ (Gaudi < v41 style) or site-packages (Gaudi >= v41, bindings)
  for _d in "$INSTALLROOT"/python "$INSTALLROOT"/lib*/python*/site-packages; do
    if [ -d "$_d" ]; then echo "prepend-path PYTHONPATH \$PKG_ROOT/${_d#$INSTALLROOT/}" >> "$INSTALLROOT/etc/modulefiles/$PKGNAME"; fi
  done
}
