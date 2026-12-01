package: scikit_build_core
description: scikit-build-core PEP 517 build backend for CMake-based Python packages
version: "1.0.3"
tag: "1.0.3"
requires:
  - Python
  - packaging
  - pyproject_metadata
  - tomli
  - exceptiongroup
  - importlib_resources
  - pathspec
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
