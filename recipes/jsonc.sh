package: jsonc
description: jsonc JSON with comments C library
version: "0.19"
source: https://github.com/json-c/json-c
tag: "json-c-%(version)s"
sources:
  # The tarball spells the name with a hyphen, so %(name)s does not fit.
  - https://lcgpackages.web.cern.ch/tarFiles/sources/json-c-%(version)s.tar.gz
requires:
  - CMake
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - cpe:2.3:a:json-c:json-c:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --cmake"
##############################
