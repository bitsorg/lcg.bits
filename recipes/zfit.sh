package: zfit
description: zfit scalable Pythonic fitting library (HEP)
version: "0.28.0"
tag: "0.28.0"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - Python
  - attrs
  - boost_histogram
  - colorama
  - colored
  - colorlog
  - deprecated
  - dill
  - dotmap
  - frozendict
  - hist
  - iminuit
  - jacobi
  - numdifftools
  - numpy
  - ordered_set
  - pandas
  - pydantic
  - PyYAML
  - scipy
  - tabulate
  - tensorflow
  - tensorflow_probability
  - tf_keras
  - texttable
  - typing_extensions
  - uhi
  - uproot
  - pyxxhash
  - zfit_interface
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
patches:
  - zfit-0.28.0.patch
---
#!/bin/bash -e
##############################
. $(bits-include PythonRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################