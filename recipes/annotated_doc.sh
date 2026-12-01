package: annotated_doc
description: annotated_doc Document parameters, class attributes, return types, and variables...
version: "0.0.5"
tag: "0.0.5"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - pkg:pypi/annotated-doc@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
