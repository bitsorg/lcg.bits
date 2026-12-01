package: DecayLanguage
description: DecayLanguage toolkit for decay descriptor parsing (HEP)
version: "1.1.1"
tag: "1.1.1"
requires:
  - Python
  - attrs
  - deprecated
  - graphviz_py
  - lark
  - numpy
  - pandas
  - particle
  - plumbum
  - graphviz
  - hepunits
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################