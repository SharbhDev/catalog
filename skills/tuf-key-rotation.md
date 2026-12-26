---
name: tuf-key-rotation
description: Rotate offline TUF root keys, isolate delegated Targets keys, bump CRL epochs, and block metadata rollbacks.
version: 0.0.1
---

# TUF Key Rotation Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Keep `root-1` offline with strict `0600` key file permissions outside Git.
2. Isolate delegated Targets keys by class (`themes-1`, `skills-1`, `policies-1`, `evals-1`).
3. Increment `root_version`, `snapshot_version`, `timestamp_version`, and `revocation_epoch` monotonically.
4. Revoke compromised key IDs and manifest SHA-256 digests inside the signed CRL metadata.
5. Verify rotated snapshots offline with `srx hub verify` before client state updates.
6. Confirm that `TufClientState` rejects any snapshot or epoch downgrade.
7. Publish only public Ed25519 keys inside compiled-in Trinity root metadata.
