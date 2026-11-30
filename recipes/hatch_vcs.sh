package: hatch_vcs
description: Hatch plugin deriving the version from Git or Mercurial
version: "0.5.0"
tag: "0.5.0"
requires:
  - Python
  - hatchling
  - setuptools_scm
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
