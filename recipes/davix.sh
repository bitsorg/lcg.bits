package: Davix
description: High-performance HTTP/WebDAV/S3/cloud storage I/O library
version: "0.9.0"
source: https://github.com/cern-fts/davix
mem_per_job: 1024
# Upstream tags are R_0_9_0, not v0.9.0; only the tarball below is
# normally used, but a wrong tag: would break a fallback clone.
tag: "R_0_9_0"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/davix-%(version)s.tar.gz
requires:
  - CMake
  - Boost
  - jsonmcpp
  - OpenSSL
  - libxml2
  - uuid
  - curl
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-2.1-or-later
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --pkgconfig"
##############################
# Davix defaults to building an embedded libcurl (deps/curl), which is fragile
# and breaks with newer toolchains ("No rule to make target …/libcurl.a"). bits
# provides curl, so use it: EMBEDDED_LIBCURL=OFF makes Davix find_package(CURL).
function Configure() {
  # libuuid provides uuid/uuid.h for Davix's Azure/S3 backend; FindUUID needs both
  # vars, so point them at the uuid package explicitly. Linux ships libuuid.so; the
  # uuid recipe ships only a static lib on macOS.
  local libuuid_ext=so
  [[ $ARCHITECTURE == osx* ]] && libuuid_ext=a
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_LIBDIR=lib \
      ${OPENSSL_ROOT:+-DOPENSSL_ROOT_DIR="$OPENSSL_ROOT"} \
      ${BOOST_ROOT:+-DBOOST_ROOT="$BOOST_ROOT"} \
      ${UUID_ROOT:+-DUUID_LIBRARY="$UUID_ROOT/lib/libuuid.$libuuid_ext"} \
      ${UUID_ROOT:+-DUUID_INCLUDE_DIR="$UUID_ROOT/include"} \
      `# 0.9.0 does find_package(nlohmann_json REQUIRED); the pool calls that` \
      `# package jsonmcpp, so point CMake at it as root.sh does.` \
      ${JSONMCPP_ROOT:+-Dnlohmann_json_ROOT="$JSONMCPP_ROOT"} \
    -DDAVIX_TESTS=OFF
}
