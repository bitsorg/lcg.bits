package: nvidia_ml_py
description: nvidia_ml_py Python Bindings for the NVIDIA Management Library
version: "13.615.71"
tag: "13.615.71"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/nvidia-ml-py@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
