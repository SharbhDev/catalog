// Sharbh Hub policy pack: enterprise MDM ceiling requiring signed artifacts.

// Block UserPinned unsigned model weights when OrgMdm enforcement is active.
forbid (
    principal,
    action == Action::"hub_install",
    resource
)
when {
    context.org_mdm == true &&
    resource.trust_tier == "user_pinned"
};

// Require SignedManifest trust for all executable artifact classes under OrgMdm.
forbid (
    principal,
    action == Action::"hub_install",
    resource
)
when {
    context.org_mdm == true &&
    resource.is_executable == true &&
    resource.trust_tier != "signed_manifest"
};

// Permit passive signed themes and verified model weights under OrgMdm.
permit (
    principal,
    action == Action::"hub_install",
    resource
)
when {
    context.org_mdm == true &&
    resource.trust_tier == "signed_manifest"
};
