package: k4geo
description: Key4hep detector geometry descriptions (DD4hep)
version: "00.27"
tag: "v00-27"
source: https://github.com/key4hep/k4geo.git
requires:
  - CMake
  - DD4hep
  - EDM4hep
  - LCIO
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
# PostInstall sets these in the modulefile, which only a module load reads; the
# spec is what init.sh carries, so a build and its tests see them too.
env:
  LCGEO: "$K4GEO_ROOT/share/k4geo"
  K4GEO: "$K4GEO_ROOT/share/k4geo"
  lcgeo_DIR: "$K4GEO_ROOT/share/k4geo"
  k4geo_DIR: "$K4GEO_ROOT/share/k4geo"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --root-inc"
##############################
function Configure() {
  # The DRC EDM4hep output plugin (Geant4Output2EDM4hep_DRC.cpp) uses a podio Frame
  # API newer than this stack's podio 01.07, so it fails to compile. Drop just that
  # niche file from the G4 plugin list (grep-guarded, idempotent; perl for BSD sed).
  if grep -q 'plugins/Geant4Output2EDM4hep_DRC.cpp' "$BITS_CMAKE_SRC/CMakeLists.txt"; then
    perl -i -ne 'print unless m#\./plugins/Geant4Output2EDM4hep_DRC\.cpp#' "$BITS_CMAKE_SRC/CMakeLists.txt"
  fi
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=${CXXSTD:-20} \
    -DBUILD_TESTING=OFF \
    -DINSTALL_COMPACT_FILES=ON \
    -DINSTALL_BEAMPIPE_STL_FILES=ON \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
function PostInstall() {
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" <<'EoF'
setenv LCGEO $PKG_ROOT/share/k4geo
setenv K4GEO $PKG_ROOT/share/k4geo
setenv lcgeo_DIR $PKG_ROOT/share/k4geo
setenv k4geo_DIR $PKG_ROOT/share/k4geo
EoF
}
