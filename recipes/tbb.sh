package: tbb
description: Intel Threading Building Blocks parallel programming library
version: "2023.2.0"
tag: "v%(version)s"
source: https://github.com/uxlfoundation/oneTBB
requires:
  - CMake
build_requires:
  - bits-recipe-tools
license: Apache-2.0
prefer_system: .*
prefer_system_check: |
  printf "#include <tbb/concurrent_unordered_map.h>\n static_assert(TBB_INTERFACE_VERSION >= 11009, \"min version check failed\");\n" | c++ -std=c++20 -xc++ - -I$(brew --prefix tbb)/include -c -o /dev/null
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --root-inc"
##############################
function Configure() {
  # Always RelWithDebInfo. A full-Debug oneTBB installs libtbb_debug.so (oneTBB
  # hard-sets CMAKE_DEBUG_POSTFIX=_debug for the Debug config), which name-based
  # finders — ROOT's bundled FindTBB, plain -ltbb — cannot locate. ATLAS never
  # hits this because it builds externals -opt (RelWithDebInfo), never -O0 Debug;
  # we pin RelWithDebInfo so tbb ships libtbb.so WITH debug info in EVERY flavour,
  # including the testbed -dbg axis. Safe against a debug consumer's NDEBUG/
  # TBB_USE_DEBUG mismatch only because oneTBB 2021+ has a unified ABI.
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
      -DCMAKE_INSTALL_LIBDIR=lib \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=RelWithDebInfo \
    -DTBB_TEST=OFF
}
