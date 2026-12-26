---
name: mcp-tool-pinning
description: Pin MCP tool digests, detect rug-pull schema drift, enforce manual_only defaults, and store bundles in read-only CAS.
version: 0.0.1
---

# MCP Tool Pinning Check

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Checklist

1. Pin every MCP tool schema digest inside `plugins.lock` after operator approval.
2. Fail closed with `McpError::ToolRugPullDetected` when a tool schema digest changes after install.
3. Keep `manual_only: true` as the default so installed plugins add zero `Zone 0` startup tokens.
4. Confirm that `PromptAssembler` keeps at most `8` inline stubs and `600` startup tokens total.
5. Store unpacked plugin files in read-only `0o400` content-addressed storage.
6. Require explicit operator approval before a plugin invokes shell or write tools.
7. Record every tool pin change and revocation event in `srx-audit.db`.
