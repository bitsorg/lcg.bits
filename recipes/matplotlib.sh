package: matplotlib
description: Matplotlib comprehensive 2D plotting library for Python
version: "3.11.2"
tag: "3.11.2"
requires:
  - Python
  - numpy
  - nose
  - pyparsing
  - pytz
  - kiwisolver
  - pycairo
  - pillow
  - freetype
  - contourpy
  - fonttools
  - importlib_resources
  - packaging
  - python_dateutil
  - six
  - tornado
  - certifi
  - cycler
  - pybind11
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
license: PSF-2.0
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
. $(bits-include BitsMacOS)
##############################
# macOS: OpenSSL is prefer_system there, so OPENSSL_ROOT is unset and the old
# unconditional SSL_CERT_FILE resolved to /etc/openssl/cert.pem, which does not
# exist - an unreadable bundle fails every TLS verification. Take Homebrew's,
# and only when it is really there.
if bits_is_macos; then
  # brew lives under /opt/homebrew on Apple silicon and /usr/local on Intel, and
  # `brew --prefix` can succeed with empty output: take the first candidate whose
  # bundle is really readable, and set nothing at all when there is none.
  for _ca in "${OPENSSL_ROOT:-}" "$(brew --prefix openssl@3 2>/dev/null)" \
             /opt/homebrew/opt/openssl@3 /usr/local/opt/openssl@3; do
    if [ -n "$_ca" ] && [ -r "$_ca/etc/openssl/cert.pem" ]; then
      export SSL_CERT_FILE="$_ca/etc/openssl/cert.pem"
      break
    fi
  done
  unset _ca
fi
##############################
MODULE_OPTIONS="--bin --python"
##############################
