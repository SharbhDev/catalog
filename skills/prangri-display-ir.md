---
name: prangri-display-ir
description: Audit Prangri Display-IR rendering code for pure Rust invariants and zero JavaScript.
version: 0.0.1
---

# Prangri Display-IR Audit Checklist

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Keep Prangri (`pn`) renderer code pure Rust with zero JavaScript runtime dependency.
2. Reject inline `style=` attributes, `<script` tags, and `.wasm` assets in static pages.
3. Check dark and light theme pairs against WCAG contrast floor values.
4. Keep focus rings visible with a minimum 3.0 contrast ratio.
5. Verify SBC frame budgets and memory caps on every Display-IR probe.
6. Store Prangri specs, renderer audits, and SBC waves inside `./prangri/`.
7. Keep static catalog pages under 120 KiB gzip per HTML file.
8. Record DCO sign-off (`Signed-off-by:`) and SSH signatures on maintainer commits.
