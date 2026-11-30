package: oracle
description: Oracle Database server
version: "19.19.0.0.0"
tag: "19.19.0.0.0"
requires:
  - libaio
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-Oracle
# Binaries redistributed, as ATLAS, LHCb and CMS do on CVMFS; sources stay private (OTN).
redistributable: binaries
---
#!/bin/bash -e
##############################
. $(bits-include BinaryRecipe)
. $(bits-include BitsArch)
##############################
MODULE_OPTIONS=""
##############################
function Prepare() {
  # The mirror serves the client as oracle-<version>-linux64.tar.gz; the
  # "linux.x64" this used to ask for is not a name it answers. Only x86_64 is
  # published, so say so rather than emit an opaque 404.
  if [ "$(bits_arch_select x86_64 other)" != x86_64 ]; then
    echo "oracle: the mirror publishes no aarch64 client tarball" >&2
    return 1
  fi
  local tgz="${PKGNAME}-${PKGVERSION}-linux64.tar.gz"
  curl -fSL "https://lcgpackages.web.cern.ch/tarFiles/sources/${tgz}" -o "${tgz}"
  tar xzf "${tgz}"
  rm -f "${tgz}"
}
