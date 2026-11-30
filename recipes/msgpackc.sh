package: msgpackc
description: MessagePack C/C++ serialization library
version: "9.0.0"
tag: "9.0.0"
sources:
  # The tarball is named for the C++ release line, not %(name)s.
  - https://lcgpackages.web.cern.ch/tarFiles/sources/msgpack-c-cpp-%(version)s.tar.gz
requires:
  - CMake
  - Boost
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSL-1.0
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib --cmake"
##############################
