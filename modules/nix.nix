{ hyprland }:
{ pkgs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  imports = [ ];

  programs.hyprland = {
    enable = true;
    package = hyprland.packages.${system}.hyprland;
    portalPackage = hyprland.packages.${system}.xdg-desktop-portal-hyprland;
    withUWSM = true;
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  security.polkit.enable = true;
  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.displayManager.defaultSession = "hyprland";

  # NixOS owns the system layer; the corresponding Home Manager layer
  # is composed automatically for users managed by Home Manager.
  home-manager.sharedModules = [
    (import ./home-manager.nix { inherit hyprland; })
  ];
}
