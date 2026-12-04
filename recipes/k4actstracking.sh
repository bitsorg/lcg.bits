package: k4actstracking
description: Key4hep ACTS tracking integration
version: "0.7"
tag: "v00-07"
source: https://github.com/key4hep/k4ActsTracking.git
requires:
  - CMake
  - podio
  - EDM4hep
  - k4fwcore
  - ROOT
  - acts
build_requires:
  - bits-recipe-tools
  - k4actstracking-data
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
  # data/ fetches its files with CMake ExternalData by MD5; seed a local object store
  # from k4actstracking-data (fetched with the same MD5s) so nothing is downloaded.
  # Explicit returns: Run calls Configure in an && chain, where -e is off.
  local store="$BITS_CMAKE_BUILD/ExternalData" md5
  mkdir -p "$store/MD5" || return 1
  for md5 in "$BITS_CMAKE_SRC"/data/*.md5; do
    cp "${K4ACTSTRACKING_DATA_ROOT:?}/share/k4ActsTracking/data/$(basename "$md5" .md5)" \
       "$store/MD5/$(cat "$md5")" || return 1
    # ExternalData trusts a local store, so check the copy against the MD5 here.
    (cd "$store/MD5" && echo "$(cat "$md5")  $(cat "$md5")" | md5sum -c --quiet -) || return 1
  done
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=${CXXSTD:-20} \
    -DBUILD_TESTING=OFF \
    -DExternalData_OBJECT_STORES="$store" \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
function PostInstall() {
  # Python modules: python/ (Gaudi < v41 style) or site-packages (Gaudi >= v41, bindings)
  for _d in "$INSTALLROOT"/python "$INSTALLROOT"/lib*/python*/site-packages; do
    if [ -d "$_d" ]; then echo "prepend-path PYTHONPATH \$PKG_ROOT/${_d#$INSTALLROOT/}" >> "$INSTALLROOT/etc/modulefiles/$PKGNAME"; fi
  done
}
