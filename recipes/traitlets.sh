package: traitlets
description: traitlets typed Python attributes with observability
version: "5.15.1"
tag: "5.15.1"
requires:
  - Python
  - six
  - decorator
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