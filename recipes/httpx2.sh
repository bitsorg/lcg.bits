package: httpx2
description: httpx2 The next generation HTTP client
version: "2.13.1"
tag: "2.13.1"
requires:
  - Python
  - anyio
  - httpcore2
  - idna
  - truststore
  - typing_extensions
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/httpx2@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
