# Product Requirements Document (3FS Testing & CI)

## Overview
Implement automated unit and integration testing, basic coverage reporting, and CI workflows for 3FS across C++, Rust, and Python components.

## Goals
- Build and test on every PR and push
- Run unit and integration tests across modules
- Collect and upload coverage artifacts (C++/Rust/Python)
- Provide clear docs and pre-commit hooks

## Non-Goals (Phase 1)
- Enforcing 100% coverage gate for all code paths
- Performance gating in CI

## Success Metrics
- CI completes within 45 minutes
- Coverage artifacts uploaded per job
- Pre-commit checks complete within 30 seconds locally

## Requirements
- Build C++ via CMake; run gtest-based tests under `tests/`
- Build Rust crates; run `cargo test`
- Run Python tests under `tests/` (e.g., `tests/fuse`)
- Publish coverage reports/artifacts
- Single-command docs for local and CI usage

## Acceptance Criteria
- `.github/workflows/test.yml` runs C++, Rust, Python tests and uploads artifacts
- `TESTING.md` documents local test and coverage steps
- `.pre-commit-config.yaml` provides formatting and basic checks
