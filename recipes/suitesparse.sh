package: suitesparse
description: SuiteSparse sparse matrix algorithms collection
version: "5.10.1"
source: https://github.com/DrTimothyAldenDavis/SuiteSparse
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - blas
  - mpfr
  - gmp
# macOS: source suitesparse from Homebrew (suite-sparse) — SuiteSparse sparse-matrix suite (no consumers). prefer_system gated
# osx.* so Linux keeps building from source below.
prefer_system: "osx.*"
homebrew_formula: suite-sparse
prefer_system_check: |
  #!/bin/bash
  # Only runs on macOS (osx.* gate). Install on demand with `bits --brew`;
  # otherwise HomebrewRecipe reports the missing formula at build time.
  if [ "${BITS_BREW:-}" = "1" ] && ! brew --prefix suite-sparse >/dev/null 2>&1; then
    brew install suite-sparse >&2 || true
  fi
  echo "bits_system_replace: suitesparse"
prefer_system_replacement_specs:
  suitesparse:
    version: "homebrew"
    build_requires:
      - bits-recipe-tools
    recipe: |
      #!/bin/bash -e
      MODULE_OPTIONS="--bin --lib"
      HOMEBREW_FORMULA=suite-sparse
      . $(bits-include HomebrewRecipe)
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: BSD-3-Clause
patches:
  - suitesparse-5.10.1.patch
---
#!/bin/bash -e
##############################
. $(bits-include MakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# Its top-level CMakeLists declares a minimum below what CMake 4 accepts, and
# make drives those cmake runs, so a -D on our side would never reach them.
# lcgcmake pins the same 5.10.1, so there is nothing to move to.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
##############################
function Make() {
  # lcgcmake builds this with BUILD_COMMAND <VOID> and only `make install`:
  # that builds and installs the libraries without the demos and tests, so the
  # demo targets - which want a runtime library path, and link CUDA - are never
  # built at all. It also passes the paths through LIBRARY_PATH and CPATH, which
  # gcc honours, instead of overriding CFLAGS/LDFLAGS that the modules' own
  # makefiles already populate.
  export LIBRARY_PATH="$INSTALLROOT/lib${BLAS_ROOT:+:$BLAS_ROOT/lib}${MPFR_ROOT:+:$MPFR_ROOT/lib}${GMP_ROOT:+:$GMP_ROOT/lib}${LIBRARY_PATH:+:$LIBRARY_PATH}"
  export CPATH="$INSTALLROOT/include${MPFR_ROOT:+:$MPFR_ROOT/include}${GMP_ROOT:+:$GMP_ROOT/include}${CPATH:+:$CPATH}"
  # CUDA=no is ours, not lcgcmake's: a host nvcc in /usr/bin makes
  # SuiteSparse_config.mk set CUDA_PATH=/usr, and CHOLMOD then links
  # /usr/lib64/libcudart.so, an EL path. lcgcmake's builders have no nvcc.
  make CUDA=no ${JOBS:+-j $JOBS} install ${CC:+CC=$CC} \
    INSTALL_LIB=$INSTALLROOT/lib \
    INSTALL_INCLUDE=$INSTALLROOT/include \
    BLAS=-lopenblas LAPACK=-lopenblas
}
function MakeInstall() { true; }
