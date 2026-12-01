package: gunicorn
description: Gunicorn Python WSGI HTTP Server for UNIX
version: "27.0.1"
tag: "27.0.1"
requires:
  - Python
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