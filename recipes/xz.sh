package: xz
description: XZ Utils lossless data compression (LZMA/XZ format)
version: "5.8.3"
source: https://github.com/tukaani-project/xz
tag: "v%(version)s"
# bits upgrade: no tarball of 5.8.3, built from the git tag
# sources:
#   - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: 0BSD AND GPL-2.0-or-later
references:
  - cpe:2.3:a:tukaani:xz:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
##############################
MODULE_OPTIONS="--bin --lib --pkgconfig"
##############################

# No release tarball of this version, so configure has to be generated. xz's
# autogen.sh then builds translated man pages with po4a and exits non-zero when
# the tool is absent; upstream documents --no-po4a for exactly that.
function Configure() {
  ./autogen.sh --no-po4a
  ./configure --prefix="$INSTALLROOT"
}
