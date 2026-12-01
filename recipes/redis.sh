package: redis
description: redis-py Python client for Redis
version: "8.2.0"
tag: "8.2.0"
requires:
  - Python
  - async_timeout
  - deprecated
  - packaging
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################