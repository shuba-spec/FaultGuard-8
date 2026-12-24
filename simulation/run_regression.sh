#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
for tb in tb_alu tb_cpu; do
  iverilog -g2012 -s "$tb" -o "build/$tb" rtl/*.v "simulation/$tb.v"
  vvp "build/$tb"
done
echo 'ALL INCLUDED TESTS PASSED'
