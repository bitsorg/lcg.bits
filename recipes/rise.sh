package: rise
description: RISE Jupyter/IPython Slideshow extension
# lcgcmake's 5.7.2.2 is its own name for this sdist (same sha256): PyPI has no 5.7.2.2.
version: "5.7.2.dev2"
tag: "5.7.2.dev2"
requires:
  - Python
  - notebook
  - jupyter_core
  - traitlets
  - decorator
  - tornado
  - beautifulsoup4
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
