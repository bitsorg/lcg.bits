package: optree
description: optree optimised PyTree utilities for JAX/PyTorch
# 0.17.0, not lcgcmake's 0.14.1: that release stops at cp313 and has no cp314
# wheel at all, so pip builds the sdist, whose setup.py needs CMake on PATH —
# and bits installs with --no-build-isolation. 0.17.0 is the first release with
# a stock cp314 manylinux wheel (x86_64 and aarch64), so nothing is built; it is
# the minimum that fixes it, not the newest. Keep ahead of lcgcmake here.
version: "0.17.0"
tag: "0.17.0"
requires:
  - Python
  - typing_extensions
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################