package: hist
description: Hist powerful histogramming based on boost-histogram
version: "2.12.0"
tag: "2.12.0"
requires:
  - Python
  - hatchling
  - boost_histogram
  - histoprint
  - numpy
  - more_itertools
  - matplotlib
  - scipy
  - iminuit
  - mplhep
  - dask
  - packaging
  - typing_extensions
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