package: qibo
description: Qibo open-source quantum computing framework
version: "0.3.7"
tag: "0.3.7"
requires:
  - Python
  # 0.3.7 moved cma to an extra; kept because nothing else in the pool needs it
  # and externals.sh does not name it, so dropping it stops it being built.
  - cma
  - joblib
  - networkx
  - numpy
  - openqasm3
  - scipy
  - sympy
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
