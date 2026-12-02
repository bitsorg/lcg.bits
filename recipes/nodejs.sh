package: nodejs
description: Node.js JavaScript runtime built on V8
version: "26.13.1"
tag: "v26.13.1"
source: https://github.com/nodejs/node.git
requires:
  - Python
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - cpe:2.3:a:nodejs:node.js:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
export CXXFLAGS="-fPIC -g -O2"
export CFLAGS="-fPIC -g -O2"
#unset ENABLE_IPO
#unset CXXSTD
