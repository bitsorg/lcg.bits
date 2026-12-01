package: coffea
description: Coffea Columnar Object Framework For Effective Analysis
version: "2026.9.0"
tag: "2026.9.0"
requires:
  - bokeh
  - dask
  - distributed
  - ipywidgets
  - parsl
  - tcut_to_qastle
  - torch
  - aiohttp
  - loky
  - awkward
  - cachetools
  - cloudpickle
  - correctionlib
  - fsspec
  - fsspec_xrootd
  - hist
  - py_lz4
  - lz4
  - matplotlib
  - mplhep
  - numba
  - numpy
  - packaging
  - pandas
  - pyarrow
  - scipy
  - toml
  - tqdm
  - uproot
  - aiostream
  - dask_awkward
  - dask_histogram
  - vector
  - pydantic
  - requests
  - rich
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