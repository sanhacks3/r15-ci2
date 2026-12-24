#!/usr/bin/env bash
set -u
echo "bash $BASH_VERSION on $(uname -n)"
check() {
  local got
  got=$(bash scripts/slug.sh "$1")
  [ "$got" = "$2" ] || { echo "FAIL slug '$1': got '$got', want '$2'"; exit 1; }
}
check "Release Notes 2026" "release-notes-2026"
check "a, b" "a-b"
check "  Hello, World!  " "hello-world"
echo "all tests passed"
