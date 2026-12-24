---
name: shulni-effect-audit
description: Audit Shulni effect signatures and arena allocation bounds across exported functions.
version: 0.0.1
---

# Shulni Effect and Arena Audit

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Declare every I/O, clock, RNG, and secret effect in the function signature.
2. Reject hidden global mutable state and ambient filesystem authority.
3. Bound each linear arena with an explicit byte ceiling before allocation.
4. Verify zero escaping references outlive their owning arena scope.
5. Check each error path returns a typed value without silent panics.
6. Confirm zero unsafe pointer casts appear outside audited runtime seams.
7. Run the deterministic compiler test suite after every effect-table change.
