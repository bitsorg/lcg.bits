package: interface_meta
description: interface_meta provides a convenient way to expose an extensible API with enforced...
version: "2.0.1"
tag: "2.0.1"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - pkg:pypi/interface-meta@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
