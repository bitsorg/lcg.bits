package: uv_build
description: The uv PEP 517 build backend
version: "0.12.24"
tag: "0.12.24"
requires:
  - rust
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
# No pure-Python wheel upstream: pip installs a per-platform wheel wrapping a
# prebuilt Rust binary. Nothing is compiled here.
license: MIT OR Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
