---
name: cleanroom-license
description: Check Apache-2.0 DCO compliance and enforce the permissive Cargo license allowlist.
version: 0.0.1
---

# Clean-Room License Allowlist Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Confirm the repository uses `Apache-2.0` (`LICENSE`) with DCO-only sign-off (`Signed-off-by:`).
2. Allow only `MIT`, `Apache-2.0`, `BSD-2-Clause`, `BSD-3-Clause`, `ISC`, `Unlicense`, `CC0-1.0`, or `Apache-2.0 WITH LLVM-exception`.
3. Allow `CC-BY-4.0` strictly for specification documents and external model weights with attribution.
4. Allow `Unicode-3.0` strictly for transitive data-table crates with `NOTICE` attribution.
5. Reject `GPL`, `AGPL`, `LGPL`, `MPL`, `EPL`, `BSD-4-Clause`, and all-rights-reserved dependencies.
6. Reject source-available licenses such as `SUL-1.0`, `FSL`, `BSL`, `ELv2`, and `Commons Clause`.
7. Do not copy source code, prompts, templates, or schemas from excluded repositories.
8. Keep `REUSE.toml` explicit with zero bare catch-all globs.
