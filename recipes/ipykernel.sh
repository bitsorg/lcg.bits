package: ipykernel
description: ipykernel IPython kernel for Jupyter
version: "7.4.0"
tag: "7.4.0"
requires:
  - Python
  - debugpy
  - ipython
  - traitlets
  - jupyter_client
  - tornado
  - matplotlib_inline
  - jupyter_core
  - nest_asyncio2
  - packaging
  - pyzmq
  # optional:
  # - setuptools
  # - six
  # - appnope
  - comm
  - nest_asyncio
  - psutil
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