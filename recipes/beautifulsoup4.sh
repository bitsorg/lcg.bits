package: beautifulsoup4
description: Beautiful Soup HTML/XML parsing library for Python
version: "4.15.0"
tag: "4.15.0"
requires:
  - Python
  - soupsieve
  - typing_extensions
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