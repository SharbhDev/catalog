// Sharbh Hub policy pack: block ambient OS I/O inside capability-restricted Shulni modules.

// Deny filesystem, network, or clock syscalls without explicit declared capability handles.
forbid (
    principal,
    action in [Action::"fs_access", Action::"net_socket", Action::"clock_read"],
    resource
)
when {
    resource.runtime_track == "shulni" && !resource.capability_declared
};

// Deny implicit environment variable reads in pure .sn library modules.
forbid (
    principal,
    action == Action::"env_read",
    resource
)
when {
    resource.runtime_track == "shulni" && resource.module_pure
};
