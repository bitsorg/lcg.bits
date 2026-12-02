package: octavekernel
description: octave_kernel Octave kernel for Jupyter notebooks
version: "1.1.0"
source: https://github.com/Calysto/octave_kernel
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/octave_kernel-%(version)s.tar.gz
requires:
  - Python
  - octave
  - metakernel
  - jupyter_client
  - ipykernel
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/octave-kernel@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################