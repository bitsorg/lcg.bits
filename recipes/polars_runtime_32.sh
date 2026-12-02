package: polars_runtime_32
description: polars_runtime_32 the compiled Polars runtime, 32-bit index build
version: "1.44.1"
tag: "1.44.1"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - pkg:pypi/polars-runtime-32@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
