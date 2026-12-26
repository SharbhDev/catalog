# Sharbh Catalog (`SharbhDev/catalog`)

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active (`Apache-2.0` source catalog for `hub.sharbh.dev`)
* **Standard:** ASD-STE100 Issue 9

## Overview

`SharbhDev/catalog` stores canonical Trinity catalog files and first-party `Apache-2.0` artifacts for Sharbh Hub (`https://github.com/SharbhDev/hub`).
Do not commit private Ed25519 signing keys to Git.

## Trinity Catalog Files

| Brand | File | Tap ID | Listings | Origins |
| :--- | :--- | :--- | :---: | :--- |
| Sharbh | [catalog.json](catalog.json) | `hub` | 42 | `https://hub.sharbh.dev/`, `https://market.sharbh.dev/` |
| Shulni | [shulni.json](shulni.json) | `shulni` | 28 | `https://hub.shulni.dev/`, `https://market.shulni.dev/`, `https://app.shulni.dev/` |
| Prangri | [prangri.json](prangri.json) | `prangri` | 29 | `https://hub.prangri.dev/`, `https://market.prangri.dev/`, `https://app.prangri.dev/` |

The three catalogs publish `99` signed listings (Snapshot `v5`) from `60` first-party `Apache-2.0` artifacts (`11` themes, `23` skills, `13` Cedar policy packs, `13` smoke eval suites).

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
| `skills/cleanroom-license` | `skill` | `skills-1` | [skills/cleanroom-license.md](skills/cleanroom-license.md) |
| `skills/zero-js-audit` | `skill` | `skills-1` | [skills/zero-js-audit.md](skills/zero-js-audit.md) |
| `skills/rust-workspace-gate` | `skill` | `skills-1` | [skills/rust-workspace-gate.md](skills/rust-workspace-gate.md) |
| `skills/shulni-c11-audit` | `skill` | `skills-1` | [skills/shulni-c11-audit.md](skills/shulni-c11-audit.md) |
| `skills/shulni-effect-audit` | `skill` | `skills-1` | [skills/shulni-effect-audit.md](skills/shulni-effect-audit.md) |
| `skills/shulni-wasi-sandbox` | `skill` | `skills-1` | [skills/shulni-wasi-sandbox.md](skills/shulni-wasi-sandbox.md) |
| `skills/prangri-display-ir` | `skill` | `skills-1` | [skills/prangri-display-ir.md](skills/prangri-display-ir.md) |
| `skills/prangri-cvd-proof` | `skill` | `skills-1` | [skills/prangri-cvd-proof.md](skills/prangri-cvd-proof.md) |
| `skills/prangri-strangler-seam` | `skill` | `skills-1` | [skills/prangri-strangler-seam.md](skills/prangri-strangler-seam.md) |
| `policies-cedar/airgap-default` | `cedar_policy_pack` | `policies-1` | [policies-cedar/airgap-default.cedar](policies-cedar/airgap-default.cedar) |
| `policies-cedar/enterprise-mdm` | `cedar_policy_pack` | `policies-1` | [policies-cedar/enterprise-mdm.cedar](policies-cedar/enterprise-mdm.cedar) |
| `policies-cedar/strict-wasm-sandbox` | `cedar_policy_pack` | `policies-1` | [policies-cedar/strict-wasm-sandbox.cedar](policies-cedar/strict-wasm-sandbox.cedar) |
| `policies-cedar/signed-only-ci` | `cedar_policy_pack` | `policies-1` | [policies-cedar/signed-only-ci.cedar](policies-cedar/signed-only-ci.cedar) |
| `evals-smoke/sharbh-ste100-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/sharbh-ste100-smoke.json](evals-smoke/sharbh-ste100-smoke.json) |
| `evals-smoke/shulni-c11-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/shulni-c11-smoke.json](evals-smoke/shulni-c11-smoke.json) |
| `evals-smoke/prangri-ir-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/prangri-ir-smoke.json](evals-smoke/prangri-ir-smoke.json) |
| `skills/trinity-multitap-sync` | `skill` | `skills-1` | [skills/trinity-multitap-sync.md](skills/trinity-multitap-sync.md) |
| `skills/airgap-bundle-verify` | `skill` | `skills-1` | [skills/airgap-bundle-verify.md](skills/airgap-bundle-verify.md) |
| `skills/shulni-ownership-audit` | `skill` | `skills-1` | [skills/shulni-ownership-audit.md](skills/shulni-ownership-audit.md) |
| `skills/prangri-motion-budget` | `skill` | `skills-1` | [skills/prangri-motion-budget.md](skills/prangri-motion-budget.md) |
| `policies-cedar/kiosk-readonly` | `cedar_policy_pack` | `policies-1` | [policies-cedar/kiosk-readonly.cedar](policies-cedar/kiosk-readonly.cedar) |
| `policies-cedar/trinity-tap-pin` | `cedar_policy_pack` | `policies-1` | [policies-cedar/trinity-tap-pin.cedar](policies-cedar/trinity-tap-pin.cedar) |
| `evals-smoke/sharbh-hub-multitap-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/sharbh-hub-multitap-smoke.json](evals-smoke/sharbh-hub-multitap-smoke.json) |
| `evals-smoke/shulni-effect-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/shulni-effect-smoke.json](evals-smoke/shulni-effect-smoke.json) |
| `evals-smoke/prangri-a11y-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/prangri-a11y-smoke.json](evals-smoke/prangri-a11y-smoke.json) |
| `skills/mcp-tool-pinning` | `skill` | `skills-1` | [skills/mcp-tool-pinning.md](skills/mcp-tool-pinning.md) |
| `skills/cedar-policy-audit` | `skill` | `skills-1` | [skills/cedar-policy-audit.md](skills/cedar-policy-audit.md) |
| `skills/shulni-abi-boundary` | `skill` | `skills-1` | [skills/shulni-abi-boundary.md](skills/shulni-abi-boundary.md) |
| `skills/prangri-focus-keyboard` | `skill` | `skills-1` | [skills/prangri-focus-keyboard.md](skills/prangri-focus-keyboard.md) |
| `policies-cedar/mcp-readonly-tools` | `cedar_policy_pack` | `policies-1` | [policies-cedar/mcp-readonly-tools.cedar](policies-cedar/mcp-readonly-tools.cedar) |
| `policies-cedar/zero-egress-build` | `cedar_policy_pack` | `policies-1` | [policies-cedar/zero-egress-build.cedar](policies-cedar/zero-egress-build.cedar) |
| `policies-cedar/display-ir-no-script` | `cedar_policy_pack` | `policies-1` | [policies-cedar/display-ir-no-script.cedar](policies-cedar/display-ir-no-script.cedar) |
| `evals-smoke/sharbh-mcp-rugpull-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/sharbh-mcp-rugpull-smoke.json](evals-smoke/sharbh-mcp-rugpull-smoke.json) |
| `evals-smoke/shulni-abi-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/shulni-abi-smoke.json](evals-smoke/shulni-abi-smoke.json) |
| `evals-smoke/prangri-focus-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/prangri-focus-smoke.json](evals-smoke/prangri-focus-smoke.json) |
| `skills/tuf-key-rotation` | `skill` | `skills-1` | [skills/tuf-key-rotation.md](skills/tuf-key-rotation.md) |
| `skills/sbom-spdx-algebra` | `skill` | `skills-1` | [skills/sbom-spdx-algebra.md](skills/sbom-spdx-algebra.md) |
| `skills/shulni-arena-budget` | `skill` | `skills-1` | [skills/shulni-arena-budget.md](skills/shulni-arena-budget.md) |
| `skills/prangri-font-budget` | `skill` | `skills-1` | [skills/prangri-font-budget.md](skills/prangri-font-budget.md) |
| `policies-cedar/tuf-rollback-guard` | `cedar_policy_pack` | `policies-1` | [policies-cedar/tuf-rollback-guard.cedar](policies-cedar/tuf-rollback-guard.cedar) |
| `policies-cedar/spdx-permissive-only` | `cedar_policy_pack` | `policies-1` | [policies-cedar/spdx-permissive-only.cedar](policies-cedar/spdx-permissive-only.cedar) |
| `policies-cedar/shulni-no-ambient-io` | `cedar_policy_pack` | `policies-1` | [policies-cedar/shulni-no-ambient-io.cedar](policies-cedar/shulni-no-ambient-io.cedar) |
| `policies-cedar/prangri-motion-reduced` | `cedar_policy_pack` | `policies-1` | [policies-cedar/prangri-motion-reduced.cedar](policies-cedar/prangri-motion-reduced.cedar) |
| `evals-smoke/sharbh-tuf-rollback-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/sharbh-tuf-rollback-smoke.json](evals-smoke/sharbh-tuf-rollback-smoke.json) |
| `evals-smoke/sharbh-spdx-algebra-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/sharbh-spdx-algebra-smoke.json](evals-smoke/sharbh-spdx-algebra-smoke.json) |
| `evals-smoke/shulni-arena-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/shulni-arena-smoke.json](evals-smoke/shulni-arena-smoke.json) |
| `evals-smoke/prangri-font-budget-smoke` | `eval_smoke_suite` | `evals-1` | [evals-smoke/prangri-font-budget-smoke.json](evals-smoke/prangri-font-budget-smoke.json) |

## Key Isolation

Each artifact class uses a separate `TUF` Targets delegation key:

* `root-1`: Offline root key governing delegations and revocation epochs.
* `themes-1`: Signs `theme` manifests only.
* `skills-1`: Signs `skill` manifests only.
* `policies-1`: Signs `cedar_policy_pack` manifests only.
* `evals-1`: Active key signing public `eval_smoke_suite` manifests (`is_blind_holdout = false`).

## Automated Hub Sync

`SharbhDev/hub` runs `.github/workflows/pages.yml` every six hours (`cron: "17 */6 * * *"`) to rebuild and deploy all eight Trinity origins from `SharbhDev/catalog`.
Set either repo secret `HUB_DISPATCH_TOKEN` or `SharbhDev` org secret `TRINITY_DISPATCH_TOKEN` (`Contents: Read and write` on `SharbhDev/hub`) to trigger immediate `catalog-updated` dispatch on push.

## Local Verification with `srx-hub`

Generate ephemeral test keys, publish a signed static snapshot with verified `/objects/` mirrors and source previews, and verify all manifests and display shards:

```text
mkdir -p ./keys && chmod 700 ./keys
for k in root-1 themes-1 skills-1 policies-1 evals-1; do
  srx-hub keygen --keys-dir ./keys --key-id "$k"
done
srx-hub catalog-check --catalog ./catalog.json --artifacts-dir .
srx-hub publish --catalog ./catalog.json --keys-dir ./keys --artifacts-dir . --out ./dist --now-utc 1800000000
srx-hub verify --snapshot ./dist/snapshot.json --root ./dist/root.json --shards-dir ./dist/shards
rm -rf ./keys ./dist
```

For live Trinity snapshots, `srx hub verify`, `srx hub search`, and `srx hub diff` use the compiled-in pinned `root-1` key without `--root`.
