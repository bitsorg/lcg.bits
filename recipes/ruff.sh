package: ruff
description: Ruff extremely fast Python linter and formatter (Rust-based)
version: "0.17.6"
sbom: tool
tag: "0.17.6"
requires:
  - rust
  - Python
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
