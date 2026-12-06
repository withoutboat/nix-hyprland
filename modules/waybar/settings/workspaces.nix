{ ... }:
{
  programs.waybar.settings.main = {
    "hyprland/workspaces" = {
      format = "{name}";
      all-outputs = true;
      active-only = false;
      on-click = "activate";
    };

    "hyprland/window" = {
      format = "{class}: {title}";
      separate-outputs = true;
      max-length = 48;
      rewrite = {
        "(.*) — Mozilla Firefox" = "󰈹 $1";
        "(.*) - Visual Studio Code" = "󰨞 $1";
      };
      tooltip = true;
      tooltip-format = "{class}\n{title}";
    };
  };
}
