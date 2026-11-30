package: hatch_nodejs_version
description: Hatch plugin reading version and metadata from package.json
version: "0.4.0"
tag: "0.4.0"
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
