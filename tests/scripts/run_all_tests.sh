#!/usr/bin/env bash
set -euo pipefail

# C++ tests
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug -DENABLE_CODE_COVERAGE=ON
cmake --build build -j
ctest --test-dir build --output-on-failure || true

# Rust tests
cargo test --all --all-features || true

# Python tests
if command -v pytest >/dev/null 2>&1; then
  pytest -q tests/fuse || true
fi

echo "All test phases attempted. See logs above for details."

