{ pkgs, ... }:

{
  home.packages = with pkgs; [
    uwsm
    pavucontrol
    cliphist
    pamixer
    hyprsunset
    btop
    hyprpicker
    hyprpolkitagent
    hyprpaper
    hyprlock
    hypridle
    wofi
    mako
    brightnessctl
    playerctl
    blueman
    breeze-hacked-cursor-theme
    telegram-desktop
    xdg-desktop-portal-gtk
    procps
  ];
}
