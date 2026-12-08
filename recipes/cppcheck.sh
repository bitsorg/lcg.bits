package: cppcheck
description: Static analysis tool for C/C++ code
version: "2.22.0"
sbom: tool
source: https://github.com/danmar/cppcheck
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - Python
  - pcre2
  - pygments
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-only
references:
  - cpe:2.3:a:cppchecksolutions:cppcheck:%(version)s
patches:
  - "cppcheck-2.22.0.patch:version=2.22.0"
  - "cppcheck-2.20.0.patch:version=2.20.0"   # ATLAS pins 2.20.0
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin"
##############################