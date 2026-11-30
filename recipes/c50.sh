package: C50
description: C5.0 decision tree algorithm Python bindings
version: "2.07"
tag: "2.07"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-2.0-or-later
---
#!/bin/bash -e
##############################
. $(bits-include MakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin"
##############################
function Prepare() {
  rsync -av --delete --exclude '**/.git' --delete-excluded "${SOURCEDIR}"/ ./
  # bits stores the raw tarball when strip-level detection fails; extract manually.
  local tgz="${PKGNAME}-${PKGVERSION}.tar.gz"
  if [ -f "${tgz}" ]; then
    # List once into a variable: `tar tzf | head -1` lets head close the pipe and
    # tar dies of SIGPIPE, which the recipe's pipefail turns into a failed
    # assignment. It races on the listing's size, so it passed for years.
    local listing first prefix
    listing=$(tar tzf "${tgz}")
    first=${listing%%$'\n'*}
    prefix=${first%%/*}
    case $'\n'"${listing}" in
      *$'\n'"${prefix}"/*) tar xzf "${tgz}" --strip-components=1 ;;
      *)                    tar xzf "${tgz}" ;;
    esac
    rm -f "${tgz}"
  fi
  # Makefile: remove csh dependency (not available on modern systems)
  find . -name Makefile -exec perl -i -pe 's|^SHELL  = /bin/csh$|#SHELL  = /bin/csh|' {} \;
  # report.c: add headers required by GCC 15 (implicit declarations are errors)
  find . -name report.c -exec perl -i -pe '$_ .= "#include <ctype.h>\n#include <string.h>\n" if m{#include <stdlib\.h>}' {} \;
  # macOS: finite() (obsolete BSD) was removed from <math.h>, so c50gt/getdata/
  # subset.c fail to compile and link. Map finite -> the C99 isfinite() macro
  # via the Makefile's $(CC).
  if bits_is_macos; then
    find . -name Makefile -exec perl -i -pe 's{^(CC\s*=\s*gcc)}{$1 -Dfinite=isfinite}' {} \;
  fi
}

function Make() {
  make ${JOBS:+-j $JOBS}
  make ${JOBS:+-j $JOBS}
}

function MakeInstall() {
  install -dm755 "$INSTALLROOT/bin"
  install -m755 c5.0 report "$INSTALLROOT/bin/"
}
