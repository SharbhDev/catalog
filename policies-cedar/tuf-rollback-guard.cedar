// Sharbh Hub policy pack: block TUF metadata version downgrades and expired envelopes.

// Deny snapshot, timestamp, or revocation epoch rollbacks below pinned client state.
forbid (
    principal,
    action == Action::"hub_sync",
    resource
)
when {
    resource.snapshot_version < context.client_snapshot_version ||
    resource.timestamp_version < context.client_timestamp_version ||
    resource.revocation_epoch < context.client_revocation_epoch
};

// Deny expired TUF root, snapshot, or timestamp metadata envelopes.
forbid (
    principal,
    action in [Action::"hub_sync", Action::"plugin_add"],
    resource
)
when {
    resource.expires_utc_secs <= context.now_utc_secs
};
