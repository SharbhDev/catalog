---
name: zero-js-audit
description: Audit static web output for zero JavaScript, zero WASM, and strict CSP compliance.
version: 0.0.1
---

# Zero-JS Static Web Audit

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Verify the output directory contains zero `.js` files and zero `.wasm` files.
2. Confirm every HTML file contains zero `<script` tags and zero inline `style=` attributes.
3. Confirm every HTML file contains zero `<input type="search">` elements.
4. Set `_headers` CSP to `default-src 'none'; style-src 'self'; connect-src 'none'; frame-ancestors 'none'; base-uri 'none'`.
5. Keep every HTML page below `120 KiB` gzipped.
6. Serve content-hashed stylesheets (`style-<hash>.css`) with `Cache-Control: public, max-age=31536000, immutable`.
7. Emit `404.html`, `robots.txt`, `sitemap.xml`, and `llms.txt` on every static origin.
8. Test every live origin for HTTP `200` on `/`, HTTP `404` on unknown paths, and zero horizontal overflow.
