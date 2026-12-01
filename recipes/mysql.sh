package: mysql
description: MySQL relational database server and client libraries
version: "12.3.3"
tag: "12.3.3"
sources:
  # version: IS the MariaDB version, as in lcgcmake. It disagreed with the
  # tarball before this commit: 11.4.13 declared, 10.11.16 fetched.
  - https://lcgpackages.web.cern.ch/tarFiles/sources/mariadb-%(version)s.tar.gz
requires:
  - CMake
  - Boost
  - yacc-like
  - jemalloc
  - libevent
  - zlib
  - libxml2
  - lz4
  - zeromq
  - msgpackc
# macOS: source the MySQL client from Homebrew's keg-only mysql-client (mysql_config
# + libmysqlclient + headers). Its one consumer (conddbmysql) links an ABI-compatible
# client, so brew 9.x works. prefer_system gated osx.* so Linux builds MariaDB below.
prefer_system: "osx.*"
homebrew_formula: mysql-client
prefer_system_check: |
  #!/bin/bash
  # Only runs on macOS (osx.* gate). Install on demand with `bits --brew`;
  # otherwise HomebrewRecipe reports the missing formula at build time.
  if [ "${BITS_BREW:-}" = "1" ] && ! brew --prefix mysql-client >/dev/null 2>&1; then
    brew install mysql-client >&2 || true
  fi
  echo "bits_system_replace: mysql"
prefer_system_replacement_specs:
  mysql:
    version: "homebrew"
    build_requires:
      - bits-recipe-tools
    recipe: |
      #!/bin/bash -e
      MODULE_OPTIONS="--bin --lib --pkgconfig"
      HOMEBREW_FORMULA=mysql-client
      . $(bits-include HomebrewRecipe)
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-2.1-only
references:
  - cpe:2.3:a:mariadb:mariadb:%(version)s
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
      -DCMAKE_BUILD_TYPE=Release \
    -DENABLE_DTRACE=0 \
    -DDOWNLOAD_BOOST=1 \
    -DWITH_BOOST="$SOURCEDIR/boost" \
    -DWITH_PCRE=bundled \
    -DMYSQL_MAINTAINER_MODE=OFF \
    `# The bundled columnstore engine declares cmake_minimum_required below` \
    `# the floor CMake 4 accepts, and we do not need that storage engine.` \
    -DPLUGIN_COLUMNSTORE=NO \
    ${LZ4_ROOT:+-DCMAKE_C_FLAGS="-I${LZ4_ROOT}/include" -DCMAKE_CXX_FLAGS="-I${LZ4_ROOT}/include"}
}
