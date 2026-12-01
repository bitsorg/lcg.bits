package: h5py
description: h5py Pythonic interface to HDF5 binary data format
version: "3.16.0"
source: https://github.com/h5py/h5py
tag: "%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - Python
  - hdf5
  - numpy
  - six
  - cython
  - packaging
  - pkg_config
  - executing
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - pkg:pypi/h5py@%(version)s
---
#!/bin/bash -e
export HDF5_DIR="${HDF5_ROOT}"
##############################
. $(bits-include PythonRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################