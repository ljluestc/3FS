# Testing Guide (3FS)

## Prerequisites
- C++ toolchain, cmake, dependencies from CI `Prepare` step
- Rust toolchain (rustc, cargo)
- Python 3.10+, `pytest`, `coverage`

## C++ Tests
```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug -DENABLE_CODE_COVERAGE=ON
cmake --build build -j
ctest --test-dir build --output-on-failure
```

## C++ Coverage (LLVM)
```bash
# Build with clang/clang++ and ENABLE_CODE_COVERAGE=ON
# Then use llvm-profdata/llvm-cov to export reports (example):
llvm-profdata merge -sparse default.profraw -o default.profdata
llvm-cov show build/bin/<test_binary> -instr-profile=default.profdata > coverage.txt
```

## Rust Tests
```bash
cargo test --all --all-features
```

## Python Tests
```bash
python -m pip install -U pytest coverage
pytest -q tests/fuse
```

## Unified Runner
Use the helper script:
```bash
bash tests/scripts/run_all_tests.sh
```

## Notes
- Coverage extraction may require installing `llvm-cov`/`llvm-profdata` for clang builds or `gcov` for gcc.
- Some integration tests may require FoundationDB client libraries and libfuse.
