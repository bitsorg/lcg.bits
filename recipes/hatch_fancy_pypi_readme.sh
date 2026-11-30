package: hatch_fancy_pypi_readme
description: Hatch metadata plugin that assembles PyPI readmes
version: "25.1.0"
tag: "25.1.0"
requires:
  - Python
  - hatchling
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
