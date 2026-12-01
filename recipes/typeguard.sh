package: typeguard
description: typeguard runtime type checking for Python
version: "4.6.0"
tag: "4.6.0"
requires:
  - setuptools_scm
  - typing_extensions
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