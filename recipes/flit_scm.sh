package: flit_scm
description: PEP 517 backend pairing setuptools_scm versions with flit_core
version: "1.7.0"
tag: "1.7.0"
requires:
  - Python
  - flit_core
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
