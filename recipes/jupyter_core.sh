package: jupyter_core
description: jupyter_core base package for Jupyter projects
version: "5.9.1"
tag: "5.9.1"
requires:
  - Python
  - traitlets
  - platformdirs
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