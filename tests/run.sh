#!/usr/bin/env bash
set -u
echo "bash $BASH_VERSION on $(uname -n)"
got=$(bash scripts/slug.sh "Release Notes 2026")
[ "$got" = "release-notes-2026" ] || { echo "FAIL slug: got $got"; exit 1; }
echo "all tests passed"
