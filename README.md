# Sharbh Catalog (`SharbhDev/catalog`)

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active (`Apache-2.0` source catalog for `hub.sharbh.dev`)
* **Standard:** ASD-STE100 Issue 9

## Overview

`SharbhDev/catalog` stores canonical Trinity catalog files and first-party `Apache-2.0` artifacts for Sharbh Hub (`https://github.com/SharbhDev/hub`).
Do not commit private Ed25519 signing keys to Git.

## Trinity Catalog Files

| Brand | File | Tap ID | Origin |
| :--- | :--- | :--- | :--- |
| Sharbh | [catalog.json](catalog.json) | `hub` | `https://hub.sharbh.dev/` and `https://market.sharbh.dev/` |
| Shulni | [shulni.json](shulni.json) | `shulni` | `https://hub.shulni.dev/` and `https://market.shulni.dev/` |
| Prangri | [prangri.json](prangri.json) | `prangri` | `https://hub.prangri.dev/` and `https://market.prangri.dev/` |

## Seeded Artifacts

| ID | Class | Delegated Key ID | Path |
| :--- | :--- | :--- | :--- |
| `themes/sharbh` | `theme` | `themes-1` | [themes/sharbh.toml](themes/sharbh.toml) |
| `themes/aranya` | `theme` | `themes-1` | [themes/aranya.toml](themes/aranya.toml) |
| `themes/contrast` | `theme` | `themes-1` | [themes/contrast.toml](themes/contrast.toml) |
| `themes/nalanda` | `theme` | `themes-1` | [themes/nalanda.toml](themes/nalanda.toml) |
| `themes/patra` | `theme` | `themes-1` | [themes/patra.toml](themes/patra.toml) |
| `themes/sandhya` | `theme` | `themes-1` | [themes/sandhya.toml](themes/sandhya.toml) |
| `themes/shunya` | `theme` | `themes-1` | [themes/shunya.toml](themes/shunya.toml) |
| `themes/sutra` | `theme` | `themes-1` | [themes/sutra.toml](themes/sutra.toml) |
| `themes/yantra` | `theme` | `themes-1` | [themes/yantra.toml](themes/yantra.toml) |
| `themes/shulni` | `theme` | `themes-1` | [themes/shulni.toml](themes/shulni.toml) |
| `themes/prangri` | `theme` | `themes-1` | [themes/prangri.toml](themes/prangri.toml) |
| `skills/ste100-check` | `skill` | `skills-1` | [skills/ste100-check.md](skills/ste100-check.md) |
| `skills/atomic-worktree` | `skill` | `skills-1` | [skills/atomic-worktree.md](skills/atomic-worktree.md) |
| `skills/shulni-c11-audit` | `skill` | `skills-1` | [skills/shulni-c11-audit.md](skills/shulni-c11-audit.md) |
| `skills/prangri-display-ir` | `skill` | `skills-1` | [skills/prangri-display-ir.md](skills/prangri-display-ir.md) |
| `policies-cedar/airgap-default` | `cedar_policy_pack` | `policies-1` | [policies-cedar/airgap-default.cedar](policies-cedar/airgap-default.cedar) |
| `policies-cedar/enterprise-mdm` | `cedar_policy_pack` | `policies-1` | [policies-cedar/enterprise-mdm.cedar](policies-cedar/enterprise-mdm.cedar) |
| `evals-smoke/sharbh-ste100-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/sharbh-ste100-smoke.json](evals-smoke/sharbh-ste100-smoke.json) |
| `evals-smoke/shulni-c11-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/shulni-c11-smoke.json](evals-smoke/shulni-c11-smoke.json) |
| `evals-smoke/prangri-ir-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/prangri-ir-smoke.json](evals-smoke/prangri-ir-smoke.json) |

## Key Isolation

Each artifact class uses a separate `TUF` Targets delegation key:

* `root-1`: Offline root key governing delegations and revocation epochs.
* `themes-1`: Signs `theme` manifests only.
* `skills-1`: Signs `skill` manifests only.
* `policies-1`: Signs `cedar_policy_pack` manifests only.
* `evals-1` (staged): Signs public `eval_smoke_suite` manifests once added to `SRX_HUB_KEYS_JSON`.

The three `evals-smoke/*.json` files remain staged in this repository.
Add their `eval_smoke_suite` entries to `catalog.json`, `shulni.json`, and `prangri.json` after provisioning `evals-1` in `SharbhDev/hub`.

## Local Verification with `srx-hub`

Generate ephemeral test keys, publish a signed static snapshot, and verify all manifests and display shards:

```text
mkdir -p ./keys && chmod 700 ./keys
for k in root-1 themes-1 skills-1 policies-1 evals-1; do
  srx-hub keygen --keys-dir ./keys --key-id "$k"
done
srx-hub catalog-check --catalog ./catalog.json --artifacts-dir .
srx-hub publish --catalog ./catalog.json --keys-dir ./keys --out ./dist --now-utc 1800000000
srx-hub verify --snapshot ./dist/snapshot.json --root ./dist/root.json --shards-dir ./dist/shards
rm -rf ./keys ./dist
```
