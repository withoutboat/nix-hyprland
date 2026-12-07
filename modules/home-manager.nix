{ hyprland, stylix }:
{ pkgs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
  hyprlandPkg = hyprland.packages.${system}.hyprland;
  hyprlandPortalPkg = hyprland.packages.${system}.xdg-desktop-portal-hyprland;
in
{
  _module.args = {
    inherit hyprlandPkg hyprlandPortalPkg;
  };

  imports = [
    stylix.homeModules.stylix
    ./packages.nix
    ./environment.nix
    ./portal.nix
    ./hyprland.nix
    ./cursor.nix
    ./lua.nix
    ./swappy.nix
    ./theme.nix
    ./firefox-style.nix
    ./theme-scripts.nix
    ./waybar
  ];

  programs.swappy.enable = true;
}
