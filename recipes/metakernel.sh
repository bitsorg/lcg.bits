package: metakernel
description: MetaKernel base Jupyter kernel with common functionality
version: "1.0.0"
tag: "1.0.0"
requires:
  - Python
  - ipython
  - pexpect
  - ipykernel
  - ipyparallel
  - comm
  - jedi
  - jupyter_core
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