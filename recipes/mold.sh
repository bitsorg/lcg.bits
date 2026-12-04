package: mold
description: mold modern high-speed linker for ELF
version: "3.0.0"
sbom: tool
source: https://github.com/rui314/mold
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - zlib
build_requires:
  - bits-recipe-tools
  - rust
  - "GCC-Toolchain:(?!osx)"
license: MIT
---
#!/bin/bash -e
# Cargo must not write to $HOME: keep the crate cache inside the build dir.
export CARGO_HOME="${BUILDDIR}/.cargo"
##############################
. $(bits-include MakeRecipe)
##############################
MODULE_OPTIONS="--bin"
##############################
# mold 3 is written in Rust. --locked builds the crates Cargo.lock pins; the mold-cli
# package is the executable, and its build also makes mold-wrapper.so (for mold -run).
function Make() {
  cargo build --release --locked -p mold-cli ${JOBS:+-j $JOBS}
}

function MakeInstall() {
  PREFIX="$INSTALLROOT" ./install-mold.sh
}
