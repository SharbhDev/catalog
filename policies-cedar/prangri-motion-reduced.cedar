// Sharbh Hub policy pack: disable non-essential motion on reduced-motion and e-ink displays.

// Deny animation frame scheduling when reduced motion or e-ink display mode is active.
forbid (
    principal,
    action == Action::"schedule_animation_frame",
    resource
)
when {
    context.prefers_reduced_motion || context.surface_mode == "eink"
};

// Deny continuous idle redraw timers on Display-IR surfaces.
forbid (
    principal,
    action == Action::"idle_redraw_timer",
    resource
)
when {
    resource.surface_class == "display_ir"
};
