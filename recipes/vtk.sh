package: VTK
description: Visualization Toolkit (VTK) for 3D graphics and data visualization
version: "9.7.1"
mem_per_job: 2048
mem_utilisation: 0.85
tag: "9.7.1"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - CMake
  - libxml2
  - glib
  - expat
  - utf8cpp
  - zlib
  - png
  - eigen
  - tiff
  - jpeg
  - double_conversion
  - lz4
  - hdf5
  - netcdfc
  - proj
  - gl2ps
  - jsonmcpp
  - jsoncpp
  - Qt5
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
references:
  - cpe:2.3:a:vtk:vtk:%(version)s
patches:
  # HDF5 2.0 renamed HDF5_ENABLE_PARALLEL to HDF5_PROVIDES_PARALLEL, so VTK's
  # bundled FindHDF5 leaves HDF5_IS_PARALLEL empty against our hdf5 2.3.0.
  # Same patch lcgcmake ships; version-gated so it cannot go stale silently.
  - "VTK-9.7.1.patch:version=9.7.1 && strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include CMakeRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function Configure() {
  # macOS: the GL backend links the OpenGL framework explicitly, and bits rewrites
  # each library's install name to a long store path, which needs the header pad.
  # Shared and module libraries only - executables are left as they are, as in
  # lcgcmake. clang makes incompatible function pointers an error by default
  # (lcgcmake turns it off for VTK on every platform; here only where we need it,
  # so the Linux GCC command line does not move - the Linux clang axis may want
  # the same flag).
  local _mac_lf=""
  if bits_is_macos; then
    _mac_lf="-framework OpenGL $(bits_macos_relocatable_ldflags)"
    # appended to the environment, not passed as -DCMAKE_C_FLAGS: a -D would
    # replace the flags bits exports instead of adding to them.
    export CFLAGS="${CFLAGS:-} -Wno-incompatible-function-pointer-types"
    export CXXFLAGS="${CXXFLAGS:-} -Wno-incompatible-function-pointer-types"
  fi
  cmake -S "$BITS_CMAKE_SRC" -B "$BITS_CMAKE_BUILD" \
      -DCMAKE_INSTALL_PREFIX="${INSTALLROOT}" \
    ${CMAKE_PREFIX_PATH:+-DCMAKE_PREFIX_PATH="${CMAKE_PREFIX_PATH}"} \
      -DCMAKE_BUILD_TYPE=Release \
    -DVTK_GROUP_ENABLE_Qt=YES \
    ${_mac_lf:+-DCMAKE_SHARED_LINKER_FLAGS="${_mac_lf}"} \
    ${_mac_lf:+-DCMAKE_MODULE_LINKER_FLAGS="${_mac_lf}"}
}
