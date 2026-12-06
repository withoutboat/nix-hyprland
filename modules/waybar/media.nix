{ ... }:
{
  programs.waybar.settings.main.mpris = {
    format = "{player_icon} {artist} — {title}";
    format-paused = "{status_icon} {artist} — {title}";
    player-icons = {
      default = "▶";
      spotify = "";
      firefox = "";
      vlc = "󰕼";
    };
    status-icons = {
      playing = "";
      paused = "";
    };
    interval = 2;
    tooltip = true;
    tooltip-format = "{player}\n{artist} — {title}\n{album}";
    max-length = 42;
    on-click = "playerctl play-pause";
    on-click-right = "playerctl next";
    on-click-middle = "playerctl previous";
  };
}
