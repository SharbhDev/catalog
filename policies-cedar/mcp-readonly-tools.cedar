// Sharbh Hub policy pack: enforce read-only MCP tool defaults and block repo-scoped overrides.

// Deny MCP write or shell actions unless an operator grants explicit approval outside repo configs.
forbid (
    principal,
    action in [Action::"mcp_tool_write", Action::"mcp_shell_exec"],
    resource
)
when {
    !context.operator_approved || context.config_layer == "repo"
};

// Deny MCP tool invocation when its locked schema digest does not match the live definition.
forbid (
    principal,
    action == Action::"mcp_tool_call",
    resource
)
when {
    resource.digest_pinned && !resource.digest_matches
};
