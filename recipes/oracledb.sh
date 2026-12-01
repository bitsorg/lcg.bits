package: oracledb
description: python-oracledb Oracle Database driver for Python
version: "26.2.0"
tag: "26.2.0"
requires:
  - Python
  - oracle
  - cryptography
  - typing_extensions
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################