package: lhapdfsets
description: LHAPDF PDF data sets needed to initialise generator repositories
version: "6.5.5"
sources:
  - "https://lhapdfsets.web.cern.ch/current/CT14lo.tar.gz,sha256:5554b2f66027accc3fe38b55b846d5c7c6d771283868187870bf9c86e5c46678"
  - "https://lhapdfsets.web.cern.ch/current/CT14nlo.tar.gz,sha256:ad62063067e1d73942b1aadcaff2e50a6b2e2d28ad989e8bd3eee5f48e05f18c"
  - "https://lhapdfsets.web.cern.ch/current/cteq6l1.tar.gz,sha256:57c9c99d7b83c8ed1ca70480a0ec7bf2183bfa1bd9276a0e146772c5cf3bb5ac"
  - "https://lhapdfsets.web.cern.ch/current/CT10.tar.gz,sha256:bcef4600c5af42d6b151b60e29297609e3604f02f5e80f8ec7767a22b185f49d"
build_requires:
  - bits-recipe-tools
license: LicenseRef-PDFSets
---
#!/bin/bash -e
##############################
. $(bits-include BinaryRecipe)
##############################
MODULE_OPTIONS=""
##############################
# The sets this package ships, and the only tarballs it will unpack.
_SETS=(CT14lo CT14nlo cteq6l1 CT10)
##############################
# Nothing needs the extracted tree: MakeInstall untars the originals.
function Prepare() { true; }
function MakeInstall() {
  # Untar the originals rather than the extracted tree: bits strips each
  # archive's common prefix, which here is the $set/ directory LHAPDF needs.
  # Named explicitly, not globbed -- SOURCEDIR is keyed by version and shared
  # across rebuilds, so a tarball from an earlier revision is still sitting there.
  local dest="$INSTALLROOT/share/LHAPDF" s t
  mkdir -p "$dest"
  for s in "${_SETS[@]}"; do
    t="$SOURCEDIR/$s.tar.gz"
    [[ -f "$t" ]] || { echo "lhapdfsets: $t is missing" >&2; return 1; }
    tar -C "$dest" --exclude '._*' --no-same-owner -xzf "$t"
  done
  # A set LHAPDF cannot read is worse than a missing one: it fails later, inside
  # whichever generator asked for it.
  for s in "${_SETS[@]}"; do
    [[ -s "$dest/$s/$s.info" && -s "$dest/$s/${s}_0000.dat" ]] || {
      echo "lhapdfsets: set $s is incomplete under $dest" >&2; return 1; }
  done
  chmod -R u+rwX,go+rX "$dest"
}
function PostInstall() {
  printf 'prepend-path LHAPDF_DATA_PATH $PKG_ROOT/share/LHAPDF\n' \
    >> "$INSTALLROOT/etc/modulefiles/$PKGNAME"
}
