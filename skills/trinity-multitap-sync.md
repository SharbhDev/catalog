---
name: trinity-multitap-sync
description: Sync, search, and verify Sharbh, Shulni, and Prangri catalog taps offline across CLI, web, TUI, and desktop.
version: 0.0.1
---

# Trinity Multi-Tap Sync Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Run `srx hub sync --brand all --egress-tier internet_relay` to cache all three Trinity snapshots.
2. Verify that each tap writes to its own directory under `<state_dir>/hub/`.
3. Confirm that `srx hub sync --brand all` refuses `--dest` and `--state` overrides.
4. Keep `AirgapLocal` as the fail-closed default when no egress tier flag is present.
5. Run `srx hub search --brand sharbh`, `--brand shulni`, and `--brand prangri` offline.
6. Confirm that `srx-web` `/marketplace?tap=<id>` preserves the selected tap on shard links and filter forms.
7. Confirm that `srx-tui` `/marketplace tap:<id>` and `srx-ui` tap chips switch taps safely.
8. Confirm that malformed or path-traversal tap IDs fall back to `hub` or fail closed.
