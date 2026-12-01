package: huggingface_hub
description: Hugging Face Hub client library for model/dataset download and sharing
version: "2.2.0"
tag: "2.2.0"
requires:
  - Python
  - setuptools
  - pip
  - requests
  - filelock
  - tqdm
  - PyYAML
  - packaging
  - click
  - fsspec
  - hf_xet
  - httpx2
  - tomli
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
