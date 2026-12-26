// Sharbh Hub policy pack: enforce zero-JS, zero-WASM, and zero inline style output on static web surfaces.

// Deny script tags, WebAssembly blobs, and inline style attributes on static web surfaces.
forbid (
    principal,
    action in [Action::"emit_script_tag", Action::"emit_wasm_blob", Action::"emit_inline_style"],
    resource
)
when {
    resource.surface_class == "static_web"
};

// Deny unbounded external font origins outside self-hosted WOFF 1.0 assets.
forbid (
    principal,
    action == Action::"emit_external_font",
    resource
)
when {
    resource.surface_class == "static_web" && resource.font_origin != "self"
};
