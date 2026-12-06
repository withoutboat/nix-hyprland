{ ... }:
{
  programs.waybar.settings.main.bluetooth = {
    format = "";
    format-connected = " {device_alias}";
    format-disabled = "󰂲";
    tooltip = true;
    tooltip-format = "{controller_alias}\n{num_connections} connected";
    on-click = "uwsm app -- blueman-manager";
  };
}
