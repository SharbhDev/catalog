---
name: shulni-wasi-sandbox
description: Verify Shulni WASI 0.3 plugin sandboxes block ambient environment access.
version: 0.0.1
---

# Shulni WASI 0.3 Sandbox Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Compile plugins as `WASI 0.3` components with zero ambient environment variables.
2. Pin deterministic fuel limits and linear memory caps in the manifest.
3. Deny outbound network sockets unless a signed Cedar policy grants explicit hosts.
4. Restrict filesystem preopens to read-only or scoped scratch directories.
5. Verify component SHA-256 digests against the signed TUF `snapshot.json` before load.
6. Reject unsigned executable artifacts when `AirgapLocal` mode is active.
7. Test deterministic replay across two clean sandbox runs with identical inputs.
