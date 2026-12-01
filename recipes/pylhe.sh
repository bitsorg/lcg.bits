package: pylhe
description: pylhe lightweight Python interface to Les Houches Event files
version: "2.1.0"
tag: "2.1.0"
requires:
  - Python
  - awkward
  - graphviz_py
  - particle
  - vector
  - graphviz
  - h5py
  - numpy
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