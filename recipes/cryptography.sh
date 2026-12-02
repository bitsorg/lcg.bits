package: cryptography
description: "cryptography Python package: cryptographic primitives"
version: "50.0.2"
tag: "50.0.2"
requires:
  - Python
  - asn1crypto
  - cffi
  - six
  - typing_extensions
build_requires:
  - bits-recipe-tools
  - "GCC-Toolchain:(?!osx)"
  # macOS x86_64 has no wheel for 50.0.2, so pip builds the sdist - and bits
  # installs with --no-build-isolation, so maturin (the declared backend,
  # >=1.14.1,<2) and its Rust toolchain have to be here already.
  - "maturin:osx.*"
  - "rust:osx.*"
license: Apache-2.0 OR BSD-3-Clause
---
#!/bin/bash -e
##############################
. $(bits-include PythonPipRecipe)
. $(bits-include BitsMacOS)
##############################
MODULE_OPTIONS="--bin --python"
##############################
# macOS x86_64 has no wheel for this version (the cp39-abi3 one is arm64 only),
# so pip builds the sdist and openssl-sys needs OPENSSL_DIR - macOS ships no
# OpenSSL headers, and this pool takes OpenSSL from Homebrew's keg-only
# openssl@3, so OPENSSL_ROOT is not set there either.
function _macos_openssl_prefix() {
  # First candidate that really has the headers. brew lives under /opt/homebrew
  # on Apple silicon and /usr/local on Intel, and `brew --prefix` can succeed
  # with empty output, so neither the exit status nor one hardcoded path is enough.
  local _c
  for _c in "${OPENSSL_ROOT:-}" "$(brew --prefix openssl@3 2>/dev/null)" \
            /opt/homebrew/opt/openssl@3 /usr/local/opt/openssl@3; do
    if [ -n "$_c" ] && [ -d "$_c/include/openssl" ]; then printf '%s' "$_c"; return 0; fi
  done
  return 1
}
if bits_is_macos; then
  # arm64 installs the cp39-abi3 wheel and never needs this, so a miss warns
  # rather than failing the build.
  if OPENSSL_DIR=$(_macos_openssl_prefix); then
    export OPENSSL_DIR
  else
    # the failed assignment still left it set but empty; do not pass that on
    unset OPENSSL_DIR
    echo "cryptography: no openssl@3 headers found; if pip falls back to the" >&2
    echo "cryptography:   sdist it will fail. brew install openssl@3" >&2
  fi
fi
##############################
