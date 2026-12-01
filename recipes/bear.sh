package: bear
description: Bear tool that generates a compile_commands.json database
version: "4.1.1"
sbom: tool
source: https://github.com/rizsotto/Bear
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
# macOS: source Bear from Homebrew. It's a standalone CLI (no consumers) and
# the Rust build has never been exercised on the macOS toolchain; the osx.*
# gate keeps Linux on the source build.
prefer_system: "osx.*"
homebrew_formula: bear
prefer_system_check: |
  #!/bin/bash
  # Only runs on macOS (osx.* gate). Install on demand with `bits --brew`;
  # otherwise HomebrewRecipe reports the missing formula at build time.
  if [ "${BITS_BREW:-}" = "1" ] && ! brew --prefix bear >/dev/null 2>&1; then
    brew install bear >&2 || true
  fi
  echo "bits_system_replace: bear"
prefer_system_replacement_specs:
  bear:
    version: "homebrew"
    build_requires:
      - bits-recipe-tools
    recipe: |
      #!/bin/bash -e
      MODULE_OPTIONS="--bin"
      HOMEBREW_FORMULA=bear
      . $(bits-include HomebrewRecipe)
build_requires:
  - bits-recipe-tools
  - rust
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
---
#!/bin/bash -e
# Cargo must not write to $HOME: keep the crate cache inside the build dir.
export CARGO_HOME="${BUILDDIR}/.cargo"
##############################
. $(bits-include MakeRecipe)
##############################
MODULE_OPTIONS="--bin"
##############################
# Bear 4 is a Rust workspace. --locked builds the crate versions the tarball's
# Cargo.lock pins, and the two packages are the ones install.sh consumes - the
# workspace also holds integration-tests, whose build.rs probes the host.
function Make() {
  cargo build --release --locked -p bear -p intercept-preload ${JOBS:+-j $JOBS}
}

function MakeInstall() {
  PREFIX="$INSTALLROOT" ./scripts/install.sh
}
