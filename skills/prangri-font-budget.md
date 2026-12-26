---
name: prangri-font-budget
description: Audit self-hosted WOFF 1.0 subset size caps (<= 1.5 MiB), font-src self CSP, and glyph coverage in Prangri.
version: 0.0.1
---

# Prangri Font Budget Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Keep total self-hosted WOFF 1.0 webfont assets at or below `1.5 MiB` per origin.
2. Enforce `font-src 'self'` in HTTP Content-Security-Policy response headers.
3. Block external CDN font requests across all static Trinity origins.
4. Verify monospace glyph coverage for box drawing, digits, and SHA-256 hex output.
5. Serve immutable cache headers for content-hashed webfont assets.
6. Confirm zero layout shift or missing glyphs when webfonts load offline.
7. Keep total page payload within the `120 KiB` gzip cap with `0 B JS`.
