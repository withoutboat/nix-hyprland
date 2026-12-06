{ ... }:
{
  programs.waybar.settings.main = {
    backlight = {
      format = "{icon} {percent}%";
      format-icons = [ "󰃞" "󰃟" "󰃠" ];
      tooltip = true;
      tooltip-format = "Brightness: {percent}%";
      on-scroll-up = "brightnessctl set 5%+";
      on-scroll-down = "brightnessctl set 5%-";
    };

    battery = {
      interval = 30;
      states = {
        warning = 30;
        critical = 15;
      };
      format = "{icon} {capacity}%";
      format-charging = "󰂄 {capacity}%";
      format-plugged = "󰚥 {capacity}%";
      format-full = "󰁹 {capacity}%";
      format-icons = [ "󰂎" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" ];
      tooltip = true;
      tooltip-format = "{capacity}% — {timeTo}";
    };

    idle_inhibitor = {
      format = "{icon}";
      format-icons = {
        activated = "󰅶";
        deactivated = "󰾪";
      };
      tooltip = true;
      tooltip-format-activated = "Idle inhibition enabled";
      tooltip-format-deactivated = "Idle inhibition disabled";
    };
  };
}
