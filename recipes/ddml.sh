package: ddml
description: DDML Machine Learning integration for DD4hep
version: "0.4"
tag: "v00-04"
source: https://github.com/key4hep/DDML.git
requires:
  - CMake
  - DD4hep
  - torch
  - onnxruntime
  - hdf5
  - openmpi
  - Python
build_requires:
  - bits-recipe-tools
  - pybind11
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # DDML's find_package(MPI) locates wrappers via mpicxx on PATH, which bits
  # doesn't add -> "Could NOT find MPI". Put OpenMPI's bin on PATH and set
  # OPAL_PREFIX (its runtime root).
  export PATH="${OPENMPI_ROOT}/bin:${PATH}"
  export OPAL_PREFIX="${OPENMPI_ROOT}"
  # PyTorch ships its CMake config inside the pip site-packages tree; point
  # find_package(Torch) at the real dir (the modulefile Torch_DIR doesn't reach
  # the build env, and a <prefix>/share/cmake symlink breaks Caffe2's prefix).
  _pyver=$(python3 -c 'import sys; print("python%d.%d" % sys.version_info[:2])')
  export Torch_DIR="${TORCH_ROOT}/lib/${_pyver}/site-packages/torch/share/cmake/Torch"
  # 0.4 adds Python bindings: pybind11's CMake config is in its site-packages tree too.
  export pybind11_DIR="${PYBIND11_ROOT}/lib/${_pyver}/site-packages/pybind11/share/cmake/pybind11"
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=${CXXSTD:-20} \
    -DBUILD_TESTING=OFF \
    -DPython3_EXECUTABLE="$(command -v python3)" \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
