---
name: shulni-arena-budget
description: Audit linear arena byte caps, zero-GC peak RSS bounds, and deterministic deallocation in Shulni .sn modules.
version: 0.0.1
---

# Shulni Arena Budget Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Declare explicit byte caps for every linear arena allocated inside `.sn` modules.
2. Confirm zero garbage-collector roots or hidden heap allocations in hot loops.
3. Verify deterministic arena teardown on both normal return and error paths.
4. Reject pointer escapes that outlive their owning arena region.
5. Measure peak RSS across representative smoke fixtures before release.
6. Check integer overflow guards on all dynamic slice and buffer growth calls.
7. Keep Track A crates free of runtime or build dependencies on `./shulni`.
