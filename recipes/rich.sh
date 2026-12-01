package: rich
description: Rich Python library for rich text and beautiful formatting
version: "15.0.0"
tag: "15.0.0"
requires:
  - Python
  - commonmark
  - pygments
  - markdown_it_py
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