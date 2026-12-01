package: ipython
description: IPython interactive Python shell and kernel
version: "9.19.1"
tag: "9.19.1"
requires:
  - Python
  - ptyprocess
  - six
  - pexpect
  - traitlets
  - prompt_toolkit
  - pygments
  - jedi
  - decorator
  - ipython_pygments_lexers
  - matplotlib_inline
  - psutil
  - stack_data
  - typing_extensions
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