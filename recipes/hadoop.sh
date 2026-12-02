package: hadoop
description: Apache Hadoop distributed storage and MapReduce framework
version: "3.3.6"
# Apache's binary release, as lcgcmake installs it: building it from source needs
# a JDK it supports (its tests call Thread.suspend(), which JDK 25 no longer has).
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/hadoop-%(version)s.tar.gz
requires:
  - java
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
references:
  - cpe:2.3:a:apache:hadoop:%(version)s
---
#!/bin/bash -e
##############################
. $(bits-include BinaryRecipe)
##############################
MODULE_OPTIONS="--bin --lib"
##############################
function PostInstall() {
  rm -rf "$INSTALLROOT/share/doc"
  chmod -R go+r "$INSTALLROOT/share"
}
