package: jupyterlab
description: JupyterLab next-generation Jupyter web-based interface
version: "4.6.4"
tag: "4.6.4"
requires:
  - ipython
  - packaging
  - tornado
  - jupyter_core
  - traitlets
  - jupyterlab_server
  - jupyter_server
  - nbclassic
  - Jinja2
  - async_lru
  - httpx
  - ipykernel
  - jupyter_builder
  - jupyter_lsp
  - notebook_shim
  - tomli
  - typing_extensions
  # optional:
  # - nodejs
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