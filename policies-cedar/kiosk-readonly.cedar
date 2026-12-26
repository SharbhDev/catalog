// Sharbh Hub policy pack: enforce read-only behavior on TV kiosk surfaces.

// Deny mutating shell, plugin, and repository push actions in TV kiosk mode.
forbid (
    principal,
    action in [Action::"shell_exec", Action::"plugin_add", Action::"git_push"],
    resource
)
when {
    context.surface_mode == "tv_kiosk"
};

// Deny outbound network egress when operating on a TV kiosk surface.
forbid (
    principal,
    action,
    resource
)
when {
    context.surface_mode == "tv_kiosk" &&
    context.egress_tier != "airgap_local"
};
