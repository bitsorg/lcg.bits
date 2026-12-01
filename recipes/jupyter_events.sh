package: jupyter_events
description: jupyter_events Jupyter event schema and logger
version: "0.12.1"
tag: "0.12.1"
requires:
  - Python
  - jsonschema
  - packaging
  - python_json_logger
  - referencing
  - rfc3339_validator
  - rfc3986_validator
  - traitlets
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################