package: wheel
description: wheel Python built-package format (PEP 427)
version: "0.48.0"
tag: "0.48.0"
requires:
  - Python
  - packaging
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
