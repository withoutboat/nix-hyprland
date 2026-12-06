{ ... }:
{
  programs.waybar.settings.main.bluetooth = {
    format = "";
    format-connected = " {num_connections}";
    format-disabled = "󰂲";
    tooltip = true;
    tooltip-format = "{controller_alias}\n{num_connections} connected";
    on-click = "uwsm app -- blueman-manager";
  };
}
