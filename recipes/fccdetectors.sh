package: fccdetectors
description: FCC detector geometry descriptions for simulation
version: "0.1pre11"
tag: "v0.1pre11"
source: https://github.com/HEP-FCC/FCCDetectors.git
requires:
  - CMake
  - DD4hep
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --root-inc"
##############################
function PostInstall() {
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" <<'EoF'
setenv FCCDETECTORS $PKG_ROOT/share/FCCDetectors
EoF
  # Python modules: python/ (Gaudi < v41 style) or site-packages (Gaudi >= v41, bindings)
  for _d in "$INSTALLROOT"/python "$INSTALLROOT"/lib*/python*/site-packages; do
    if [ -d "$_d" ]; then echo "prepend-path PYTHONPATH \$PKG_ROOT/${_d#$INSTALLROOT/}" >> "$INSTALLROOT/etc/modulefiles/$PKGNAME"; fi
  done
}
