package: uproot
description: uproot ROOT I/O in pure Python (without CERN ROOT)
version: "5.7.8"
tag: "5.7.8"
requires:
  - hatchling
  - numpy
  - awkward
  - xrootd
  - fsspec
  - typing_extensions
  - cramjam
  - pyxxhash
  - packaging
  - xxHash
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