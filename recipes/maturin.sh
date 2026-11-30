package: maturin
description: Build and publish Rust crates as Python packages
version: "1.14.1"
tag: "1.14.1"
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
