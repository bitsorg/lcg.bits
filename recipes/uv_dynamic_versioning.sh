package: uv_dynamic_versioning
description: Dynamic versioning from VCS tags for uv and hatch projects
version: "0.14.1"
tag: "0.14.1"
requires:
  - Python
  - dunamai
  - hatchling
  - Jinja2
  - tomlkit
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
# Upstream metadata declares no licence; MIT is read from its LICENSE file.
license: MIT
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
