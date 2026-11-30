package: setuptools_git_versioning
description: Setuptools plugin deriving a PEP 440 version from git
version: "3.1.0"
tag: "3.1.0"
requires:
  - Python
  - packaging
  - setuptools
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
