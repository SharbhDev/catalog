// Sharbh Hub policy pack: allow only strictly allowlisted permissive SPDX licenses.

// Deny plugin or artifact installation when SPDX evaluation admits disallowed licenses.
forbid (
    principal,
    action in [Action::"hub_pull", Action::"plugin_add"],
    resource
)
when {
    !resource.spdx_strict_permissive || resource.spdx_has_unknown
};

// Deny crate-name license exceptions inside Hub artifact verification.
forbid (
    principal,
    action == Action::"license_override",
    resource
)
when {
    resource.surface_class == "hub_catalog"
};
