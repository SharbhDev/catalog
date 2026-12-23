// Sharbh Hub policy pack: signed-only CI execution and commit verification.

// Deny CI artifact promotion without a SignedManifest trust tier.
forbid (
    principal,
    action == Action::"artifact_promote",
    resource
)
when {
    resource.trust_tier != "signed_manifest"
};

// Deny direct maintainer branch pushes without a verified SSH signature and DCO trailer.
forbid (
    principal,
    action == Action::"git_push",
    resource
)
when {
    resource.target_branch == "main" &&
    (context.ssh_signature_verified != true || context.has_dco_signoff != true)
};
