package: rsa
description: rsa pure-Python RSA cryptography implementation
version: "4.9.1"
source: https://github.com/sybrenstuvel/python-rsa
tag: "version-%(version)s"
#sources:
#  - https://lcgpackages.web.cern.ch/tarFiles/sources/%(name)s-%(version)s.tar.gz
requires:
  - Python
  - pyasn1
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: Apache-2.0
references:
  - pkg:pypi/rsa@%(version)s
#patches:
#  - rsa-4.0.patch
---
#!/bin/bash -e
##############################
. $(bits-include PythonRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
