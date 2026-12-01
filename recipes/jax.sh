package: jax
description: JAX NumPy on accelerators with autograd and JIT (Google)
version: "0.12.1"
tag: "0.12.1"
requires:
  - Python
  - numpy
  - scipy
  - absl_py
  - opt_einsum
  - typing_extensions
  - jaxlib
  - importlib_metadata
  - ml_dtypes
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