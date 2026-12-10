#!/usr/bin/env bash

set -euo pipefail

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT

cd "$workdir"

git clone --depth=1 --branch=v26.15.0 https://github.com/nodejs/node.git .

for patch in wasm-gdb-remote.diff macos-deployment-target.diff; do
  git apply "$OLDPWD/$patch"
  git diff --minimal > "$OLDPWD/$patch"
  git restore .
done
