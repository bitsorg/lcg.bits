package: statsmodels
description: statsmodels statistical models and tests for Python
version: "0.15.0"
tag: "0.15.0"
requires:
  - Python
  - numpy
  - scipy
  - pandas
  - patsy
  - cython
  - matplotlib
  - nose
  - ipython
  - packaging
  - formulaic
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################