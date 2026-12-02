package: ultralytics_platform
description: ultralytics_platform Typed Python SDK for the Ultralytics Platform API
version: "0.1.109"
tag: "0.1.109"
requires:
  - Python
  - httpx
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: AGPL-3.0-only
references:
  - pkg:pypi/ultralytics-platform@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
