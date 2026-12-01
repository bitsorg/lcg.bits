package: jupyter_builder
description: jupyter_builder JupyterLab build tools
version: "1.2.3"
tag: "1.2.3"
requires:
  - Python
  - jupyter_core
  - tomli
  - traitlets
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND ISC AND MIT
references:
  - pkg:pypi/jupyter-builder@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
