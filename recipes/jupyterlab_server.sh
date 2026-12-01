package: jupyterlab_server
description: jupyterlab_server server components for JupyterLab
version: "2.28.1"
tag: "2.28.1"
requires:
  - jupyter_server
  - pyjson5
  - babel
  - jsonschema
  - packaging
  - requests
  - Jinja2
  - json5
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