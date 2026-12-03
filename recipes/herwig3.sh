package: herwig3
description: Herwig 7 general-purpose Monte Carlo event generator
version: "7.3.0p1"
source: https://github.com/Herwig/Herwig
mem_per_job: 1500
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/Herwig-7.3.0.tar.bz2
requires:
  - thepeg
  - lhapdf
  - lhapdfsets
  - Boost
  - GSL
  - fastjet
  - vbfnlo
  # Gated behind the `openloops` flavour (off by default). The Configure body
  # already wraps --with-openloops in ${OPENLOOPS_ROOT:+...}, so Herwig builds
  # without it when the flavour is off.
  - "openloops:(?openloops)"
  - madgraph5amc
  - njet
  - gosam
  - gosam_contrib
  - Python
  - automake
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: GPL-3.0-or-later
env:
  HERWIG3_ROOT: "$HERWIG3_ROOT"
patches:
  - "herwig3-7.3.0p1.patch:strip=0"
---
#!/bin/bash -e
##############################
. $(bits-include AutoToolsRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# Where LHAPDF looks for data sets: the ambient path first, then lhapdfsets'
# (which ships CT14lo and CT14nlo) and lhapdf's own share dir.
function _lhapdf_data_path() {
  local p="${LHAPDF_DATA_PATH:-}"
  if [[ -n "${LHAPDFSETS_ROOT:-}" ]]; then p="${p:+$p:}$LHAPDFSETS_ROOT/share/LHAPDF"; fi
  if [[ -n "${LHAPDF_ROOT:-}" ]]; then p="${p:+$p:}$LHAPDF_ROOT/share/LHAPDF"; fi
  echo "$p"
}
##############################
function Configure() {
  # macOS: gated off — Herwig hard-requires ThePEG, itself gated off on macOS, so
  # produce an empty package. Remove the guards (here, Make, MakeInstall,
  # PostInstall) to resume once ThePEG works on macOS.
  bits_is_macos && { mkdir -p "$INSTALLROOT"; return 0; }
  [[ -n "$THEPEG_ROOT" ]] && export LD_LIBRARY_PATH="$THEPEG_ROOT/lib/ThePEG:$LD_LIBRARY_PATH"

  # Herwig's install-data-hook initialises its repository and needs these two
  # sets. They come from lhapdfsets; do not download them here -- lhapdf is
  # built --disable-python, so its CLI cannot import its own bindings and fails
  # at once. Check now, because the hook's own error names no path.
  local pdf_path set_dir pdf d
  pdf_path="$(_lhapdf_data_path)"
  for pdf in CT14lo CT14nlo; do
    set_dir=""
    while IFS= read -r d; do
      if [[ -n "$d" && -s "$d/$pdf/$pdf.info" && -s "$d/$pdf/${pdf}_0000.dat" ]]; then
        set_dir="$d"; break
      fi
    done < <(tr ':' '\n' <<< "$pdf_path")
    [[ -n "$set_dir" ]] || {
      echo "herwig3: PDF set $pdf not found on LHAPDF_DATA_PATH ($pdf_path);" \
           "it is shipped by lhapdfsets" >&2
      return 1
    }
  done

  autoreconf --force --install

  # aarch64 needs 64-bit integer Fortran interface
  local fcflags="-std=legacy"
  local fflags="-std=legacy"
  if [[ "$(uname -m)" == aarch64 ]]; then
    fcflags="$fcflags -fdefault-integer-8"
    fflags="$fflags -fdefault-integer-8"
  fi

  ./configure --prefix="$INSTALLROOT" \
    ${GSL_ROOT:+--with-gsl="$GSL_ROOT"} \
    ${THEPEG_ROOT:+--with-thepeg="$THEPEG_ROOT"} \
    ${THEPEG_ROOT:+--with-thepeg-headers="$THEPEG_ROOT/include"} \
    ${FASTJET_ROOT:+--with-fastjet="$FASTJET_ROOT"} \
    ${BOOST_ROOT:+--with-boost="$BOOST_ROOT"} \
    ${MADGRAPH5AMC_ROOT:+--with-madgraph="$MADGRAPH5AMC_ROOT"} \
    ${OPENLOOPS_ROOT:+--with-openloops="$OPENLOOPS_ROOT"} \
    ${GOSAM_CONTRIB_ROOT:+--with-gosam-contrib="$GOSAM_CONTRIB_ROOT"} \
    ${GOSAM_ROOT:+--with-gosam="$GOSAM_ROOT"} \
    ${NJET_ROOT:+--with-njet="$NJET_ROOT"} \
    ${VBFNLO_ROOT:+--with-vbfnlo="$VBFNLO_ROOT"} \
    "FCFLAGS=$fcflags" \
    "FFLAGS=$fflags"
}
function Make() {
  bits_is_macos && return 0
  local fflags="-std=legacy"
  [[ "$(uname -m)" == aarch64 ]] && fflags="$fflags -fdefault-integer-8"
  make ${JOBS:+-j $JOBS} all "FFLAGS=$fflags"
  # Build FxFx matrix element interface if rivet is available
  if [[ -n "$RIVET_ROOT" ]]; then
    make -C MatrixElement/FxFx \
      PATH="$RIVET_ROOT/bin:$PATH" \
      HERWIGINCLUDE="-I../../include" \
      ${BOOST_ROOT:+BOOSTINCLUDE="-I$BOOST_ROOT/include"}
  fi
}
function MakeInstall() {
  bits_is_macos && return 0
  local pdf_path; pdf_path="$(_lhapdf_data_path)"
  LHAPDF_DATA_PATH="$pdf_path" make install LHAPDF_DATA_PATH="$pdf_path"
  if [[ -n "$RIVET_ROOT" ]]; then
    make -C MatrixElement/FxFx HERWIGINSTALL="$INSTALLROOT" install
  fi
}
function PostInstall() {
  bits_is_macos && return 0
  cat >> "$INSTALLROOT/etc/modulefiles/$PKGNAME" << 'EOF'
setenv HERWIG3_ROOT $PKG_ROOT
EOF
}
