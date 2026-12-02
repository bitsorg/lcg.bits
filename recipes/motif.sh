package: motif
description: OSF/Motif — X11 widget toolkit (legacy)
version: "2.3.8"
tag: "2.3.8"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - fontconfig
  - flex
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
patches:
  - motif-2.3.8.patch
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # Legacy X11/K&R C: gcc15 defaults to C23 and errors on K&R decls, bad pointers,
  # and implicit funcs. Build gnu17 -fcommon and downgrade those errors to warnings.
  #
  # -L$FLEX_ROOT/lib: the wml flex scanners need libfl's main, but AC_PROG_LEX only
  # sets LEXLIB=-lfl if it can link it, and bits' libfl isn't on a default path
  # (otherwise the tool links with no main).
  #
  # macOS: X11 is XQuartz under /opt/X11, which configure does not search, and
  # AC_PATH_XTRA's link test needs -lXft named. clang makes incompatible
  # function pointers an error by default, which -Wno-error does not cover.
  local _mac=() _mac_cflags="" _mac_ldflags=""
  if bits_is_macos; then
    # a command-line assignment beats the environment, so keep any inherited
    # CPPFLAGS rather than replacing it (as CFLAGS/LDFLAGS below do)
    _mac=("CPPFLAGS=-I/opt/X11/include${CPPFLAGS:+ ${CPPFLAGS}}" X_EXTRA_LIBS=-lXft)
    _mac_cflags=" -Wno-incompatible-function-pointer-types"
    _mac_ldflags=" -L/opt/X11/lib"
  fi
  ./configure --disable-printing --prefix "$INSTALLROOT" \
    CFLAGS="${CFLAGS:-} -std=gnu17 -fcommon -Wno-error -Wno-incompatible-pointer-types -Wno-implicit-function-declaration${_mac_cflags}" \
    LDFLAGS="${LDFLAGS:-} ${FLEX_ROOT:+-L${FLEX_ROOT}/lib}${_mac_ldflags}" \
    "${_mac[@]}"
}

function Make() {
  # Skip demos: they reference X toolkit symbols libXm leaves undefined and don't
  # link -lX11. Blank demos/Makefile so the recursive build/install skips it.
  if [ -f demos/Makefile ]; then
    printf 'all:\ninstall:\ninstall-am:\ninstall-data:\ninstall-exec:\ncheck:\nclean:\n' > demos/Makefile
  fi
  make ${JOBS:+-j$JOBS}
}
