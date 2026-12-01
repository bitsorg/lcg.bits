package: libffi
description: libffi portable foreign function interface library
version: "3.8.0"
source: https://github.com/libffi/libffi
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
# macOS: libffi's aarch64 sysv.S failed on Apple's assembler at 3.4.2, so it is
# sourced from Homebrew (libffi) and has not been built from source here since
# - a very stable low-level lib (the SDK even ships one).
# Gated osx.* so Linux keeps building from source below.
prefer_system: "osx.*"
homebrew_formula: libffi
prefer_system_check: |
  #!/bin/bash
  # Only runs on macOS (osx.* gate). Install on demand with `bits --brew`;
  # otherwise HomebrewRecipe reports the missing formula at build time.
  if [ "${BITS_BREW:-}" = "1" ] && ! brew --prefix libffi >/dev/null 2>&1; then
    brew install libffi >&2 || true
  fi
  echo "bits_system_replace: libffi"
prefer_system_replacement_specs:
  libffi:
    version: "homebrew"
    build_requires:
      - bits-recipe-tools
    recipe: |
      #!/bin/bash -e
      MODULE_OPTIONS="--lib --pkgconfig"
      HOMEBREW_FORMULA=libffi
      . $(bits-include HomebrewRecipe)
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - cpe:2.3:a:libffi_project:libffi:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
##############################
MODULE_OPTIONS="--bin --lib --pkgconfig"
##############################
function Configure() {
  ./configure --prefix=$INSTALLROOT ${_libffi_opt}
}
