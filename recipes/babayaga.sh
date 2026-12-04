package: babayaga
description: BabaYaga NLO Monte Carlo generator for e+e- radiative processes
version: "fcc1.0.0"
tag: "fcc1.0.0"
sources:
  - "https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/%(name)s-%(version)s.tar.bz2,sha256:bfd474e267972ae06d7e622de87db7ba5edcbb2e1323838d4a299ac3cd23dce8"
  # What the bundled recolas/recola-collier-1.4.0 downloads from hepforge (a bot check now),
  # with the MD5s its CMake checks. RECOLA is in bits-store only (bits store add-source).
  - "https://lcgpackages.web.cern.ch/tarFiles/sources/MCGeneratorsTarFiles/collier-1.2.4.tar.gz,md5:3dc0ff3d8689a64a1ab95e27188c2c53"
  - "https://recola.hepforge.org/downloads/recola-1.4.0.tar.gz,md5:d317fe7450be2e3fb4b65a5e3a38f575"
# hepforge's bot-check page must fail the fetch, not the build
enforce_checksums: true
build_requires:
  - CMake
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: LicenseRef-BabaYaga
# Redistribution cleared: Key4hep already distributes it on CVMFS (2026-10-19).
patches:
  - babayaga-fcc1.0.0.patch
---
#!/bin/bash -e
##############################
. $(bits-include MakeRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
# babayaga's nested CMake (bundled recola/COLLIER) predates the CMake >= 4 policy
# floor, so it fails. A top-level -D can't reach it; export
# CMAKE_POLICY_VERSION_MINIMUM, which every cmake invocation honours.
export CMAKE_POLICY_VERSION_MINIMUM=3.5
##############################
function Prepare() {
  rsync -av --delete --exclude '**/.git' --delete-excluded "${SOURCEDIR}"/ ./
  # recola's CMake takes a file it finds in download/ (named f=<file>, from its
  # ?f= URLs) when its MD5 matches, instead of downloading it.
  local dl=recolas/recola-collier-1.4.0/download f
  mkdir -p "$dl"
  for f in collier-1.2.4.tar.gz recola-1.4.0.tar.gz; do mv "$f" "$dl/f=$f"; done
}
function MakeInstall() {
  mkdir -p "$INSTALLROOT/bin"
  # MakeRecipe builds out-of-source, so the linked executable is in the build dir
  # (cwd), not $SOURCEDIR. Locate it in the build tree.
  local bin
  bin=$(find . -maxdepth 3 -name babayaga-fcc -type f | head -1)
  : "${bin:?babayaga-fcc was not produced by the build}"
  chmod +x "$bin"
  cp "$bin" "$INSTALLROOT/bin/"
}
