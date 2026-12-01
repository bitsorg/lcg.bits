package: qulacs
description: Qulacs fast quantum circuit simulator for Python
version: "0.6.14"
source: https://github.com/qulacs/qulacs
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - Python
  - Boost
  - scipy
  - numpy
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: MIT
references:
  - pkg:pypi/qulacs@%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include PythonRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
# Upstream defaults to -march=native and probes the build host for SIMD, so a
# published binary would need the builder's AVX/SVE. setup.py turns these into
# -DOPT_FLAGS/-DUSE_SIMD, which win over those defaults. QULACS_OPT_FLAGS must
# stay non-empty: setup.py drops the flag if it is, and -march=native returns.
export QULACS_OPT_FLAGS="-O3"
export USE_SIMD="No"
##############################