package: fpdf2
description: fpdf2 minimalist PDF creation library for Python
version: "2.9.0"
tag: "2.9.0"
requires:
  - Python
  - defusedxml
  - pillow
  - fonttools
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LGPL-3.0-or-later
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################