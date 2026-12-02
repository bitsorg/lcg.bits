package: polars
description: Polars fast DataFrame library for Python (Rust-backed)
version: "1.44.1"
tag: "1.44.1"
requires:
  - Python
  - wheel
  - jemalloc
  - polars_runtime_32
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