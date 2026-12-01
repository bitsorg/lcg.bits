package: python_json_logger
description: python_json_logger JSON Log Formatter for the Python Logging Package
version: "4.2.0"
tag: "4.2.0"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-2-Clause
references:
  - pkg:pypi/python-json-logger@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
