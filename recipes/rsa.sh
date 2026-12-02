package: rsa
description: rsa pure-Python RSA cryptography implementation
version: "4.9.1"
# No git source: upstream published 4.9.1 to PyPI without tagging it (the newest
# tag is version-4.9), so a git checkout cannot find it. The sdist is no use
# either - its backend is poetry-core, which pip cannot fetch under
# --no-build-isolation - and rsa ships a pure-Python wheel, so take that.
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
. $(bits-include PythonPipRecipe)
##############################
MODULE_OPTIONS="--bin --python"
##############################
