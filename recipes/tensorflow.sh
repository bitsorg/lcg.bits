package: tensorflow
description: TensorFlow open-source machine learning framework (Google)
version: "2.22.0"
tag: "2.22.0"
requires:
  - Python
  - numpy
  - six
  - wheel
  - tensorboard
  - absl_py
  - keras_applications
  - keras_preprocessing
  - opt_einsum
  - wrapt
  - google_pasta
  - flatbuffers
  - typing_extensions
  - jax
  - packaging
  - astunparse
  - gast
  - grpcio
  - h5py
  - keras
  - libclang
  - ml_dtypes
  - protobuf
  - requests
  - termcolor
# optional:
# - TensorRT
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
