package: k4pfhitml
description: Key4hep ML hit-based particle flow (k4PFHitML)
version: "00.02"
tag: "v00-02"
source: https://github.com/key4hep/k4PFHitML.git
requires:
  - CMake
  - EDM4hep
  - k4fwcore
  - Gaudi
  - ROOT
  - DD4hep
  - onnxruntime
  - torch
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
patches:
  # v00-02 still has the template's names, which clash with k4_project_template's
  # plugin library and CMake config; rename them as upstream later did.
  - "k4pfhitml-00.02.patch:version=00.02"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # PyTorch ships its CMake config inside the pip site-packages tree; point
  # find_package(Torch) there (the modulefile Torch_DIR doesn't reach the build env).
  _pyver=$(python3 -c 'import sys; print("python%d.%d" % sys.version_info[:2])')
  export Torch_DIR="${TORCH_ROOT}/lib/${_pyver}/site-packages/torch/share/cmake/Torch"
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=${CXXSTD:-20} \
    -DBUILD_TESTING=OFF \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION="${ENABLE_IPO}"
}
