---
name: sbom-spdx-algebra
description: Audit strict SPDX boolean algebra (AND = max, OR = min), permissive allowlists, and zero copyleft admission.
version: 0.0.1
---

# SBOM SPDX Algebra Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Evaluate compound SPDX expressions with `AND = max` restrictiveness and `OR = min` restrictiveness.
2. Admit only allowlisted permissive licenses (`Apache-2.0`, `MIT`, `BSD-2-Clause`, `BSD-3-Clause`, `ISC`, `CC0-1.0`, `Unlicense`).
3. Restrict `CC-BY-4.0` strictly to specification documents and external model weights with attribution.
4. Reject copyleft (`GPL`, `AGPL`, `LGPL`, `MPL`, `EPL`) and source-available licenses.
5. Enforce zero crate-name exceptions inside `srx-policy::hub::is_allowed_hub_spdx`.
6. Check `REUSE.toml` coverage for every new catalog artifact before publishing.
7. Fail closed when an SPDX expression is empty, malformed, or unknown.
