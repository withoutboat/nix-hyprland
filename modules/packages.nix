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
    awg-proxy
  ];
}
