---
name: prangri-strangler-seam
description: Verify tickless idle loops and StranglerSeam isolation in Prangri hosts.
version: 0.0.1
---

# Prangri StranglerSeam Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Keep the host idle loop strictly tickless (`0 Hz`) when no input or animation runs.
2. Emit only the 10 approved display-list primitives across all renderers.
3. Balance every clip push with a matching clip pop before frame commit.
4. Coalesce dirty grid damage before flushing to the framebuffer swapchain.
5. Verify focus-ring reachability across compact, desktop, tablet, and TV breakpoints.
6. Occlude embedded webviews whenever a protected safety modal is active.
7. Keep zero busy-slot mutations across 1,000 swapchain frame tests.
