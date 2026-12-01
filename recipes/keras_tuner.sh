package: keras_tuner
description: KerasTuner hyperparameter tuning library for Keras
version: "1.4.8"
tag: "1.4.8"
requires:
  - Python
  - packaging
  - numpy
  - requests
  - scipy
  - ipython
  - kt_legacy
  - keras
  - grpcio
  - protobuf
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