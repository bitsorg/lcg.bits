package: pandorapfa
description: PandoraPFA particle flow algorithm for calorimeter reconstruction
version: "05.03.00"
source: https://github.com/PandoraPFA/PandoraPFA
tag: "v%(version)s"
sources:
  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
build_requires:
  - bits-recipe-tools
license: BSD-3-Clause
patches:
  # Installs the package configs its macro writes under lib/cmake (lcgcmake's 04.11.02 patch).
  - "pandorapfa-05.03.00.patch:version=05.03.00"
---
#!/bin/bash -e
##############################
. $(bits-include BinaryRecipe)
##############################
MODULE_OPTIONS=""
##############################
# Only the cmakemodules are installed, as lcgcmake does: the superbuild would clone and
# build PandoraSDK and PandoraMonitoring from GitHub, which are packages of their own here.
function MakeInstall() {
  mkdir -p "$INSTALLROOT"
  cp -r cmakemodules "$INSTALLROOT/cmakemodules"
}
