package: libtraceevent
description: Linux kernel trace event parsing library
version: "1.8.4"
source: https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-2.1-only
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  true  # libtraceevent uses plain make, no configure step
}
function Make() {
  make ${JOBS:+-j $JOBS}
}
function MakeInstall() {
  # Upstream puts the .pc in pkg-config's own first search dir, which is
  # /usr/lib64/pkgconfig on EL but a multiarch path on Debian; pin it under the
  # prefix instead, so the lib64 move below carries it along. DESTDIR is
  # prepended to pkgconfig_dir, and the Makefile declares it with ?=.
  make ${JOBS:+-j $JOBS} DESTDIR=$INSTALLROOT \
    pkgconfig_dir=/usr/local/lib64/pkgconfig install
  mv -f $INSTALLROOT/usr/local/lib64  $INSTALLROOT/
  mv -f $INSTALLROOT/usr/local/include $INSTALLROOT/
  # fix pkg-config paths
  perl -i -pe "s@/usr/local@$INSTALLROOT@" \
    $INSTALLROOT/lib64/pkgconfig/libtraceevent.pc
  perl -i -pe "s@lib64@lib@" \
    $INSTALLROOT/lib64/pkgconfig/libtraceevent.pc
  # perf expects libtraceevent in lib; keep lib64 for plugin discovery
  ln -sf $INSTALLROOT/lib64 $INSTALLROOT/lib
  rm -rf $INSTALLROOT/usr
}
