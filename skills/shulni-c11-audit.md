---
name: shulni-c11-audit
description: Audit Shulni ISO C11 code generation for strict standards compliance and Track A isolation.
version: 0.0.1
---

# Shulni ISO C11 Audit Checklist

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Keep Track A Sharbh pure Rust with zero Track B build or runtime dependency.
2. Emit strict ISO C11 from `shulni/crates/srx-sn` only under ADR-0009.
3. Compile generated C11 code with `-std=c11 -pedantic-errors -Werror`.
4. Reject compiler extensions, inline assembly, and undefined behavior paths.
5. Check that every exported `.sn` function declares explicit effects and bounds.
6. Verify deterministic output across repeated compiler runs on identical input.
7. Store Shulni specs, probes, and compiler crates inside `./shulni/`.
8. Record DCO sign-off (`Signed-off-by:`) and SSH signatures on maintainer commits.
