package: virtualenv
description: virtualenv tool to create isolated Python environments
version: "21.15.5"
tag: "21.15.5"
requires:
  - Python
  - appdirs
  - distlib
  - filelock
  - six
  - platformdirs
  - packaging
  - python_discovery
  - typing_extensions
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