package: typer
description: Typer CLI framework based on Python type hints
version: "0.29.3"
tag: "0.29.3"
requires:
  - Python
  - click
  - annotated_doc
  - pydantic
  - rich
  - shellingham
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