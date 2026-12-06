{ pkgs, hyprlandPkg, ... }:
{
  programs.waybar.settings.main = {
    "custom/search" = {
      format = " Search";
      tooltip = false;
      on-click = "uwsm app -- ${pkgs.wofi}/bin/wofi --show drun";
    };

    "custom/vial" = {
      format = " {}";
      exec = "test -s /tmp/vial_layer && cat /tmp/vial_layer || echo 'BASE'";
      signal = 8;
      tooltip = true;
      tooltip-format = "Vial Layer: {}";
    };

    "hyprland/language" = {
      format = "{}";
      format-en = "EN";
      format-ru = "RU";
      tooltip = true;
      tooltip-format = "{long}";
      on-click = "${hyprlandPkg}/bin/hyprctl switchxkblayout all next";
    };
  };
}
