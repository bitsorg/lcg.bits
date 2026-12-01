package: tf_keras
description: tf-keras official Keras for TensorFlow 2
version: "2.21.0"
tag: "2.21.0"
requires:
  - Python
  - tensorflow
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