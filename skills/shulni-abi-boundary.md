---
name: shulni-abi-boundary
description: Audit Shulni .sn ISO C11 FFI struct layout, fixed integer widths, and Track A isolation under ADR-0009.
version: 0.0.1
---

# Shulni ABI Boundary Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Compile generated Track B ISO C11 output with `-std=c11 -pedantic-errors -Werror`.
2. Use explicit fixed-width integer types across every `.sn` FFI boundary struct.
3. Verify struct alignment and field order before cross-boundary pointer exchange.
4. Reject implicit signedness conversions, uninitialized fields, and undefined behavior.
5. Confirm that Track A crates hold zero build or runtime dependencies on `./shulni`.
6. Keep arena-allocated buffers scoped to one explicit ownership lifetime.
7. Emit zero ambient filesystem, network, or clock calls inside pure ABI helpers.
