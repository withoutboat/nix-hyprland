{ pkgs, hyprlandPkg }:
{
  main = {
            layer = "top";
            position = "bottom";
            height = 36;
            spacing = 4;
            modules-left = [ "hyprland/workspaces" ];
            modules-center = [ "custom/search" ];
            modules-right = [ "custom/vial" "hyprland/language" "cpu" "memory" "clock" ];
  
            "hyprland/workspaces" = {
              format = "{name}";
              all-outputs = true;
              active-only = false;
              on-click = "activate";
            };
  
            "custom/search" = {
              format = "  Search applications...";
              tooltip = false;
              on-click = "uwsm app -- ${pkgs.wofi}/bin/wofi --show drun";
            };
  
            "custom/vial" = {
              format = "  {}";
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
  
            cpu = {
              interval = 2;
              format = "  {usage}%";
              states = {
                warning = 75;
                critical = 90;
              };
              tooltip = true;
              tooltip-format = "CPU: {usage}%\nLoad: {load}";
              on-click = "uwsm app -- ghostty -e btop || ghostty -e btop";
            };
  
            memory = {
              interval = 2;
              format = "󰍛  {percentage}%  󰾴  {swapPercentage}%";
              format-alt = "󰍛  {used:0.1f}G/{total:0.1f}G  󰾴  {swapUsed:0.1f}G/{swapTotal:0.1f}G";
              states = {
                warning = 75;
                critical = 90;
              };
              tooltip = true;
              tooltip-format = "RAM: {used:0.1f}GiB / {total:0.1f}GiB ({percentage}%)\nSwap: {swapUsed:0.1f}GiB / {swapTotal:0.1f}GiB ({swapPercentage}%)";
              on-click = "uwsm app -- ghostty -e btop || ghostty -e btop";
            };
  
            clock = {
              format = "{:%H:%M  %d.%m.%Y}";
              format-alt = "{:%H:%M:%S  %A, %d %B %Y}";
              tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
            };
          };
}
