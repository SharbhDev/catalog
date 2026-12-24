---
name: prangri-cvd-proof
description: Verify Prangri dark and light theme contrast ratios across CVD palettes.
version: 0.0.1
---

# Prangri CVD Contrast Proof Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Verify every theme pair defines both dark and light polarities in TOML tokens.
2. Audit all 44 quantized RGB565 states for protan, deutan, and tritan separation.
3. Enforce perceptual distance `delta_e_ok >= 0.12` on every CVD status pair.
4. Confirm text tokens pass APCA perceptual contrast floors on canvas and panel fills.
5. Use Okabe-Ito overrides inside `cvd_overlay` for pass, warn, fail, and info tokens.
6. Never rely on hue alone; pair every status badge with text or distinct shape.
7. Re-generate swatch sheets and compare PPM digests after any token edit.
