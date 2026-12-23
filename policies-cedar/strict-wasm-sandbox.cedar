// Sharbh Hub policy pack: fail-closed WASI 0.3 sandbox memory, fuel, and capability bounds.

// Deny WASI plugin execution when declared memory exceeds the safe default cap (64 MiB).
forbid (
    principal,
    action == Action::"plugin_exec",
    resource
)
when {
    resource.class == "wasi_plugin" &&
    resource.max_memory_mib > 64
};

// Deny WASI plugins that omit an explicit deterministic fuel cap.
forbid (
    principal,
    action == Action::"plugin_exec",
    resource
)
when {
    resource.class == "wasi_plugin" &&
    resource.fuel_limit <= 0
};

// Deny filesystem access outside the scoped workspace root.
forbid (
    principal,
    action == Action::"fs_write",
    resource
)
when {
    resource.in_workspace_root != true
};
