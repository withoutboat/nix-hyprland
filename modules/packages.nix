{ pkgs, ... }:

{
  # Hyprland compositor, desktop shell, and its supporting utilities.
  # User applications (including their proxy launchers) belong to nix-home.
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
    xdg-desktop-portal-gtk
    procps
  ];
}
