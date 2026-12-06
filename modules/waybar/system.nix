{ ... }:
{
  programs.waybar.settings.main = {
    temperature = {
      thermal-zone = 0;
      interval = 5;
      critical-threshold = 80;
      format = " {temperatureC}°C";
      format-critical = " {temperatureC}°C";
      tooltip = true;
    };

    cpu = {
      interval = 2;
      format = " {usage}%";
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
      format = "󰍛 {percentage}% 󰾴 {swapPercentage}%";
      format-alt = "󰍛 {used:0.1f}G/{total:0.1f}G 󰾴 {swapUsed:0.1f}G/{swapTotal:0.1f}G";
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

    tray = {
      icon-size = 16;
      spacing = 8;
      show-passive-items = true;
    };
  };
}
