{ ... }:
{
  programs.waybar.settings.main.pulseaudio = {
    format = "{icon} {volume}%";
    format-bluetooth = "{icon} {volume}%";
    format-muted = "󰝟";
    format-icons = {
      headphone = "";
      hands-free = "󰋎";
      headset = "󰋎";
      phone = "";
      portable = "";
      car = "";
      default = [ "" "" "" ];
    };
    scroll-step = 5;
    tooltip = true;
    tooltip-format = "{desc}\nVolume: {volume}%";
    on-click = "uwsm app -- pavucontrol";
    on-click-right = "pamixer -t";
  };
}
