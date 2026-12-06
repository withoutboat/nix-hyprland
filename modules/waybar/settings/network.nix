{ ... }:
{
  programs.waybar.settings.main.network = {
    format-wifi = " {essid}";
    format-ethernet = "󰈀 {ipaddr}";
    format-linked = "󰈀 {ifname}";
    format-disconnected = "󰖪";
    tooltip = true;
    tooltip-format = "{ifname}\n{ipaddr}/{cidr}\nSignal: {signalStrength}%\nDown: {bandwidthDownBits}\nUp: {bandwidthUpBits}";
    interval = 5;
  };
}
