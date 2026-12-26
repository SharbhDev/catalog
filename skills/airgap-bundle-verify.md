---
name: airgap-bundle-verify
description: Verify offline Hub snapshots, monotonic TUF client state, and local mirror bundles under AirgapLocal.
version: 0.0.1
---

# Air-Gapped Bundle Verification

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Copy the signed snapshot, root metadata, and display shards from removable media into a real directory.
2. Reject symlinks in cache directories and snapshot input paths before you read bytes.
3. Run `srx hub verify --snapshot snapshot.json --root root.json --shards-dir shards` offline.
4. Check that `snapshot.json` stays below `2 MiB` and every shard stays below `120 KiB` gzip.
5. Confirm that `TufClientState` versions increase monotonically and reject rollback attempts.
6. Verify every pulled artifact digest against the signed manifest SHA-256 before `0400` CAS storage.
7. Confirm that zero outbound sockets open while `AirgapLocal` is active.
8. Check that `revocation_epoch` advances cleanly when you import a newer signed CRL snapshot.
