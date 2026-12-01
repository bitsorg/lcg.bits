package: jupyter_server
description: jupyter_server backend server for Jupyter web apps
version: "2.21.1"
tag: "2.21.1"
requires:
  - anyio
  - Jinja2
  - tornado
  - pyzmq
  - traitlets
  - jupyter_core
  - argon2_cffi
  - jupyter_client
  - jupyter_events
  - jupyter_server_terminals
  - nbconvert
  - nbformat
  - overrides
  - packaging
  - prometheus_client
  - send2trash
  - terminado
  - websocket_client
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