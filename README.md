# Sharbh Catalog (`SharbhDev/catalog`)

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active (`Apache-2.0` source catalog for `hub.sharbh.dev`)
* **Standard:** ASD-STE100 Issue 9

## Overview

`SharbhDev/catalog` stores the canonical `catalog.json` specification and first-party `Apache-2.0` artifacts for Sharbh Hub (`https://github.com/SharbhDev/hub`).
Do not commit private Ed25519 signing keys to Git.

## Seeded Artifacts

| ID | Class | Delegated Key ID | Path |
| :--- | :--- | :--- | :--- |
| `themes/sharbh` | `theme` | `themes-1` | [themes/sharbh.toml](themes/sharbh.toml) |
| `themes/aranya` | `theme` | `themes-1` | [themes/aranya.toml](themes/aranya.toml) |
| `themes/contrast` | `theme` | `themes-1` | [themes/contrast.toml](themes/contrast.toml) |
| `skills/ste100-check` | `skill` | `skills-1` | [skills/ste100-check.md](skills/ste100-check.md) |
| `skills/atomic-worktree` | `skill` | `skills-1` | [skills/atomic-worktree.md](skills/atomic-worktree.md) |
| `policies-cedar/airgap-default` | `cedar_policy_pack` | `policies-1` | [policies-cedar/airgap-default.cedar](policies-cedar/airgap-default.cedar) |
| `policies-cedar/enterprise-mdm` | `cedar_policy_pack` | `policies-1` | [policies-cedar/enterprise-mdm.cedar](policies-cedar/enterprise-mdm.cedar) |

## Key Isolation

Each artifact class uses a separate `TUF` Targets delegation key:

* `root-1`: Offline root key governing delegations and revocation epochs.
* `themes-1`: Signs `theme` manifests only.
* `skills-1`: Signs `skill` manifests only.
* `policies-1`: Signs `cedar_policy_pack` manifests only.

## Local Verification with `srx-hub`

Generate ephemeral test keys, publish a signed static snapshot, and verify all manifests and display shards:

```text
mkdir -p ./keys && chmod 700 ./keys
for k in root-1 themes-1 skills-1 policies-1; do
  srx-hub keygen --keys-dir ./keys --key-id "$k"
done
srx-hub publish --catalog ./catalog.json --keys-dir ./keys --out ./dist --now-utc 1800000000
srx-hub verify --snapshot ./dist/snapshot.json --root ./dist/root.json --shards-dir ./dist/shards
rm -rf ./keys ./dist
```
