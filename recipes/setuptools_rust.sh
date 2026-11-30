package: setuptools_rust
description: Setuptools plugin for building Rust extension modules
version: "1.11.0"
tag: "1.11.0"
requires:
  - rust
  - Python
  - setuptools
  - semantic_version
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
