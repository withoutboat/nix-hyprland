-- ==========================================
-- CURSOR & INPUT CONFIGURATION
-- ==========================================
hl.config({
  cursor = {
    inactive_timeout = 2,
    enable_hyprcursor = true,
    sync_gsettings_theme = true,
  },
  input = {
    kb_layout = "us,ru",
  },
})

hl.env("XCURSOR_THEME", "Breeze_Hacked")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Breeze_Hacked")
hl.env("HYPRCURSOR_SIZE", "24")

-- ==========================================
-- DESKTOP & WAYLAND INTEGRATION
-- ==========================================
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Native Wayland for Electron / Chromium apps (Slack, Copilot, etc.)
hl.env("NIXOS_OZONE_WL", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- Toolkit Wayland backends
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
