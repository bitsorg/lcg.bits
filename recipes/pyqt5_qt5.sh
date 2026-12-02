package: pyqt5_qt5
description: pyqt5_qt5 The subset of a Qt installation needed by PyQt5
version: "5.15.19"
tag: "5.15.19"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-3.0-only
references:
  - pkg:pypi/PyQt5-Qt5@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
