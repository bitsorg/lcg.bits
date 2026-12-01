package: pyqt_builder
description: PyQt-builder PEP 517 builder for PyQt packages
version: "1.21.0"
tag: "1.21.0"
requires:
  - Python
  - packaging
  - sip
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-only
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################