package: opentelemetry_api
description: opentelemetry_api OpenTelemetry Python API
version: "1.45.2"
tag: "1.45.2"
requires:
  - Python
  - typing_extensions
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
references:
  - pkg:pypi/opentelemetry-api@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
