package: python_discovery
description: Library that finds Python interpreters on a machine
version: "1.9.4"
tag: "1.9.4"
requires:
  - Python
  - filelock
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
