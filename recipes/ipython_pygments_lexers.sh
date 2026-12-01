package: ipython_pygments_lexers
description: ipython_pygments_lexers Defines a variety of Pygments lexers for highlighting IPython code
version: "1.1.1"
tag: "1.1.1"
requires:
  - Python
  - pygments
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/ipython-pygments-lexers@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
