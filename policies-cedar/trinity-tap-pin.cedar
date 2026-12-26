// Sharbh Hub policy pack: pin sync and install operations to official Trinity taps.

// Deny Hub sync or plugin installation from taps outside the Trinity allowlist.
forbid (
    principal,
    action in [Action::"hub_sync", Action::"plugin_add"],
    resource
)
when {
    !(resource.tap_id in ["hub", "shulni", "prangri"])
};

// Deny repository-scoped configuration from mutating trusted tap definitions.
forbid (
    principal,
    action == Action::"tap_config_write",
    resource
)
when {
    context.config_layer == "repo"
};
