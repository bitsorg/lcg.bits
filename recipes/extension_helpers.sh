package: extension_helpers
description: extension-helpers Python build helpers for compiled extensions
version: "1.4.0"
tag: "1.4.0"
requires:
  - Python
  - tomli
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