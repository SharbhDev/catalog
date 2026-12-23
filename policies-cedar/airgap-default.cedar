// Sharbh Hub policy pack: fail-closed AirgapLocal egress and unsigned executable block.

// Deny outbound network egress when the active tier is AirgapLocal.
forbid (
    principal,
    action == Action::"network_egress",
    resource
)
when {
    context.egress_tier == "airgap_local"
};

// Deny unsigned executable artifacts from Sharbh Hub.
forbid (
    principal,
    action == Action::"hub_install",
    resource
)
when {
    resource.is_executable == true &&
    resource.trust_tier != "signed_manifest"
};
