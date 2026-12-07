{ pkgs, ... }:

let
  proxychainsConf = pkgs.writeText "awg-proxychains.conf" ''
    strict_chain
    proxy_dns
    quiet_mode

    [ProxyList]
    socks5 127.0.0.1 25344
  '';

  awg-proxy = pkgs.writeShellScriptBin "awg-proxy" ''
    exec ${pkgs.proxychains-ng}/bin/proxychains4 -q -f ${proxychainsConf} "$@"
  '';
in
{
  # Hyprland and its desktop environment dependencies belong to this module.
  # User applications are installed and configured by nix-home.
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
    awg-proxy
  ];
}
