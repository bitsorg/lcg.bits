package: clupatra
description: Clupatra Kalman-filter track finding for ILC/CLICdp
version: "01.04"
tag: "v01-04"
source: https://github.com/iLCSoft/Clupatra.git
requires:
  - CMake
  - ilcutil
  - marlin
  - marlinutil
  - GSL
  - DD4hep
  - ROOT
  - marlintrk
  - kaltest
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# 01.04 declares CMAKE_MINIMUM_REQUIRED(VERSION 2.6), below what CMake 4
# accepts, and lcgcmake's devkey pins the same version, so there is nothing to
# move to. Export rather than -D: the recipe keeps CMakeRecipe's default.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
##############################
