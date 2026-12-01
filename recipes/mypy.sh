package: mypy
description: mypy optional static type checker for Python
version: "2.4.1"
sbom: tool
tag: "2.4.1"
requires:
  - Python
  - typing_extensions
  - mypy_extensions
  - tomli
  - pathspec
  - librt
  - ast_serialize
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