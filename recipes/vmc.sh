package: vmc
description: VMC (Virtual Monte Carlo) interface library
version: "2.0"
source: https://github.com/vmc-project/vmc
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - ROOT
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-3.0-or-later
prepend_path:
  ROOT_INCLUDE_PATH:
    - "$VMC_ROOT/include/vmc"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    `# Declares a cmake_minimum_required below the floor CMake 4 accepts;` \
    `# nothing newer upstream.` \
    -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
    -DCMAKE_CXX_STANDARD=17 \
    -DBUILD_SHARED_LIBS=ON \
    -DCMAKE_INSTALL_LIBDIR=lib
}
function PostInstall() {
  printf 'prepend-path ROOT_INCLUDE_PATH $PKG_ROOT/include/vmc\n' >> "$INSTALLROOT/etc/modulefiles/$PKGNAME"
}
