package: build
description: build PEP 517 compliant Python package builder
version: "1.6.1"
tag: "1.6.1"
requires:
  - Python
  - tomli
  - packaging
  - pep517
  - importlib_metadata
  - pyproject_hooks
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