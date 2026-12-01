package: formulaic
description: formulaic An implementation of Wilkinson formulas
version: "1.2.2"
tag: "1.2.2"
requires:
  - Python
  - interface_meta
  - narwhals
  - numpy
  - pandas
  - scipy
  - typing_extensions
  - wrapt
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - pkg:pypi/formulaic@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
