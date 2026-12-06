{ ... }:
{
  programs.waybar.settings.main = {
    layer = "top";
    position = "bottom";
    height = 36;
    spacing = 4;

    modules-left = [
      "hyprland/workspaces"
      "hyprland/window"
    ];

    modules-center = [
      "custom/search"
      "mpris"
    ];

    modules-right = [
      "custom/vial"
      "hyprland/language"
      "pulseaudio"
      "network"
      "bluetooth"
      "backlight"
      "battery"
      "temperature"
      "cpu"
      "memory"
      "idle_inhibitor"
      "clock"
      "tray"
    ];
  };
}
