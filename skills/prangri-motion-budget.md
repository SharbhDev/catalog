---
name: prangri-motion-budget
description: Audit Prangri Display-IR surfaces for morph fidelity levels F0-F4, reduced motion, and 120 Hz frame budgets.
version: 0.0.1
---

# Prangri Motion Budget Audit

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Confirm that `F0` disables all transitions, blur filters, and decorative shadows.
2. Honor `prefers-reduced-motion: reduce` across CSS, desktop, mobile, and TV surfaces.
3. Keep animated properties strictly on GPU-composited `transform` and `opacity` channels.
4. Verify that every interactive frame finishes within the `8.33 ms` budget for `120 Hz` displays.
5. Gate variable-refresh drops to static idle frames so battery draw stays minimal.
6. Keep zero layout-thrashing width, height, top, or left animations inside interactive loops.
7. Verify that focus rings stay visible at `>= 3:1` contrast under every morph tier (`F0`–`F4`).
8. Confirm that OLED dark presets emit zero diffuse drop shadows on card surfaces.
