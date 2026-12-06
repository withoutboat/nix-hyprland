{ pkgs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  hyprlandPkg = inputs.hyprland.packages.${system}.hyprland;
  hyprlandPortalPkg = inputs.hyprland.packages.${system}.xdg-desktop-portal-hyprland;
in
{
  _module.args = {
    inherit hyprlandPkg hyprlandPortalPkg;
  };

  imports = [
    ./packages.nix
    ./environment.nix
    ./portal.nix
    ./hyprland.nix
    ./cursor.nix
    ./lua.nix
    ./swappy.nix
    ./waybar
  ];

  programs.swappy.enable = true;
}
