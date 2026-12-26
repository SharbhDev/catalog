---
name: cedar-policy-audit
description: Audit fixed O(1) Cedar policy templates, fail-closed forbid defaults, OrgMdm precedence, and repo-config blocks.
version: 0.0.1
---

# Cedar Policy Audit Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Use fixed `O(1)` Cedar policy templates instead of dynamic overlay policy files.
2. Start every security policy pack with fail-closed `forbid` rules for risky actions.
3. Confirm that `ConfigLayer::OrgMdm` overrides `UserGlobal` and repository settings.
4. Block repository configuration files from edits to trusted taps, egress tiers, or policy rules.
5. Reject `UserPinned` unsigned model weights when `OrgMdm` policy mode is active.
6. Verify that blocked actions emit a clear `BlockExplainCard` reason to the operator.
7. Keep policy evaluation pure with zero HTTP, TLS, or filesystem I/O inside `srx-policy`.
