package: Geant4
description: Geant4 Monte Carlo particle transport simulation toolkit
version: "11.5.0"
source: https://github.com/Geant4/geant4
mem_per_job: 1500
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/geant4.%(version)s.tar.gz
requires:
  - CMake
  - XercesC
  - expat
  - Python
  - Boost
  - clhep
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-Geant4-SL-1.0
acknowledgment: "Includes software developed by Members of the Geant4 Collaboration (http://cern.ch/geant4)."
prepend_path:
  ROOT_INCLUDE_PATH:
    - "$GEANT4_ROOT/include/Geant4"
    - "$GEANT4_ROOT/include"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# MULTITHREADED=ON as LCG builds it (lcgcmake projects/CMakeLists.txt:392,434),
# paired with the TLS model below, which only matters for an MT build. OFF was
# the pool's inherited alidist default, set in defaults-gcc13.sh at the port;
# the profile knob is long gone and only this literal was left behind.
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_FLAGS="-fPIC" \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DGEANT4_USE_GDML=ON \
    -DXERCESC_ROOT_DIR="${XercesC_ROOT}" \
    -DGEANT4_USE_SYSTEM_CLHEP=ON \
    -DGEANT4_USE_G3TOG4=ON \
    -DGEANT4_INSTALL_DATA=ON \
    -DGEANT4_ENABLE_TESTING=OFF \
    -DBUILD_SHARED_LIBS=ON \
    -DGEANT4_INSTALL_EXAMPLES=OFF \
    -DGEANT4_BUILD_MULTITHREADED=ON \
    -DGEANT4_BUILD_TLS_MODEL=global-dynamic \
    -DGEANT4_BUILD_CXXSTD="${CXXSTD:-20}"
}
function PostInstall() {
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" << 'MODEOF'
prepend-path ROOT_INCLUDE_PATH $PKG_ROOT/include/Geant4
prepend-path ROOT_INCLUDE_PATH $PKG_ROOT/include
MODEOF
}
