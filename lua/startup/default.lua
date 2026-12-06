local helpers = require("lua.core.applications")
local app = helpers.app
hl.on("hyprland.start", function()
  -- Finalize UWSM session & export variables to systemd and D-Bus activation environments.
  -- This eliminates app startup delays (resolving 10-25s UWSM and xdg-desktop-portal timeouts).
  hl.exec_cmd("uwsm finalize")
  hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE NIXOS_OZONE_WL ELECTRON_OZONE_PLATFORM_HINT")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE NIXOS_OZONE_WL ELECTRON_OZONE_PLATFORM_HINT")
  hl.exec_cmd(app("waybar"))
end)
