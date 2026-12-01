package: tf2onnx
description: tf2onnx convert TensorFlow models to ONNX format
version: "1.17.0"
source: https://github.com/onnx/tensorflow-onnx
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/tensorflow-onnx-%(version)s.tar.gz
requires:
  - numpy
  - onnx
  - requests
  - six
  - flatbuffers
  - onnxruntime
  - tensorflow
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
patches:
  - "tf2onnx-1.17.0.patch:version=1.17.0"
references:
  - pkg:pypi/tf2onnx@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################