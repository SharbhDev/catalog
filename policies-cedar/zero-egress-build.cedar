// Sharbh Hub policy pack: block outbound network egress during local build and test phases.

// Deny HTTP requests, Hub sync, and DNS lookups during build or test execution.
forbid (
    principal,
    action in [Action::"http_request", Action::"hub_sync", Action::"dns_lookup"],
    resource
)
when {
    context.phase in ["build", "test"]
};

// Deny overriding AirgapLocal egress from repository-scoped configuration files.
forbid (
    principal,
    action == Action::"egress_tier_change",
    resource
)
when {
    context.config_layer == "repo"
};
