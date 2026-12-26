---
name: shulni-ownership-audit
description: Audit Shulni (.sn) modules for linear ownership, borrow escape, and zero-GC arena bounds.
version: 0.0.1
---

# Shulni Linear Ownership Audit

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Verify that each linear resource has one owner and one deterministic drop path.
2. Reject functions that return references to stack-local or expired arena allocations.
3. Confirm that mutable borrows do not alias active immutable borrows in the same scope.
4. Bound every arena allocator with an explicit byte ceiling and clean exhaustion error.
5. Verify that emitted Track B ISO C11 code compiles cleanly with `-std=c11 -pedantic-errors -Werror`.
6. Reject implicit heap allocations inside no-alloc or real-time annotated functions.
7. Keep zero runtime garbage-collection hooks or hidden reference counts in generated code.
8. Confirm that every public `.sn` module documents ownership transfer rules on its signature.
