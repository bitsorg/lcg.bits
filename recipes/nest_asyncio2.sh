package: nest_asyncio2
description: nest_asyncio2 Patch asyncio to allow nested event loops
version: "1.7.3"
tag: "1.7.3"
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/nest-asyncio2@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
