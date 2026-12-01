package: meson_python
description: meson-python - Meson Python build backend (mesonpy)
version: "0.22.1"
tag: "0.22.1"
requires:
  - Python
  - meson
  - packaging
  - pyproject_metadata
  - tomli
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
---
#!/bin/bash -e
# Rebuild trigger: ensure this is built with corrected PythonPipRecipe
##############################
. $(bits-include PythonPipRecipe)
##############################
PYPI_NAME="meson-python"
##############################
MODULE_OPTIONS="--bin --python"
##############################
