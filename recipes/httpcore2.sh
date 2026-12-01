package: httpcore2
description: httpcore2 A minimal low-level HTTP client
version: "2.13.1"
tag: "2.13.1"
requires:
  - Python
  - h11
  - truststore
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/httpcore2@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
