package: sqlalchemy
description: SQLAlchemy SQL toolkit and object-relational mapper
version: "2.1.9"
tag: "2.1.9"
requires:
  - Python
  - typing_extensions
  - greenlet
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