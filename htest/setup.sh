#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
K=$(realpath "$1")
S=$(realpath "$2")
rm -rf build/src
mkdir -p build
bash "$S/htest/setup.sh" "$K" > /dev/null
cp -r "$S/build/src" build/src
patch -s -p1 -d build < patch/smt.patch
rm build/src/smp_arb.v
echo "build/src：$(find build/src -name '*.v' -o -name '*.sv' | wc -l) 个源文件"
