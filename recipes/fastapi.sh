package: fastapi
description: FastAPI high-performance async web framework for APIs
version: "0.162.0"
tag: "0.162.0"
requires:
  - Python
  - pydantic
  - starlette
  - typing_extensions
  - annotated_doc
  - opentelemetry_api
  - typing_inspection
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