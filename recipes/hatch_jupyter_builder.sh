package: hatch_jupyter_builder
description: Hatch build hook for building Jupyter packages
version: "0.10.0"
tag: "0.10.0"
requires:
  - Python
  - hatchling
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
