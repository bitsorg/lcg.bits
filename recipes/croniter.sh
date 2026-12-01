package: croniter
description: croniter provides iteration for datetime object with cron like format
version: "7.0.0"
tag: "7.0.0"
requires:
  - Python
  - python_dateutil
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - pkg:pypi/croniter@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
