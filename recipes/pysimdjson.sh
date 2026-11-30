package: pysimdjson
description: pysimdjson Python bindings for simdjson JSON library
version: "7.0.1"
tag: "7.0.1"
requires:
  - Python
  # 7.x builds its extension from csimdjson.pyx and no release ships a
  # cp314 wheel, so pip builds the sdist and Cython has to run. pybind11
  # went away upstream when it switched to Cython.
  - cython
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