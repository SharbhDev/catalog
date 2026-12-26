---
name: prangri-focus-keyboard
description: Audit 3.0:1 focus-ring contrast, zero-JS keyboard order, TV D-pad safety, and focus-trap freedom in Display-IR.
version: 0.0.1
---

# Prangri Focus and Keyboard Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Verify that every focus ring keeps at least `3.0:1` contrast against adjacent surfaces.
2. Confirm that Tab and Shift+Tab move focus in visual order without JavaScript.
3. Check that zero modal overlays or shard disclosures trap keyboard focus.
4. Verify TV D-pad navigation reaches all controls inside overscan safe areas.
5. Keep visible `:focus-visible` outlines on links, summary rows, and tap switcher pills.
6. Confirm that `prefers-reduced-motion: reduce` disables non-essential transitions.
7. Verify that static web pages stay at `0 B JS`, `0 B WASM`, and `0 Hz` idle redraws.
