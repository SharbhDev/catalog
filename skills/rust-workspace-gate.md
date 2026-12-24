---
name: rust-workspace-gate
description: Validate stable Rust Edition 2024 formatting, clippy lints, and workspace test gates.
version: 0.0.1
---

# Rust Workspace Gate Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Target stable Rust (`Edition 2024`, Cargo resolver `3`, rolling MSRV `1.92.0+`).
2. Run `cargo fmt --all -- --check` before each commit.
3. Run `cargo clippy --all-targets -- -D warnings` with zero warnings allowed.
4. Run `cargo test --all-targets` and verify all unit and integration tests pass.
5. Keep build automation in pure Rust (`cargo xtask`); do not add shell scripts under `scripts/`.
6. Wrap each `Foundation` crate behind a first-party trait.
7. Run `cargo xtask docs check` after editing Markdown docs.
8. Sign every direct maintainer commit with SSH (`commit.gpgsign=true`) and DCO (`-s`).
