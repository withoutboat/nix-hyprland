{ lib, pkgs, hyprlandPortalPkg, ... }:

{
  xdg.portal = {
    # Home Manager's Hyprland module sets this to false when
    # portalPackage is null. This module owns and installs its portal
    # backend explicitly, so keep the portal service enabled.
    enable = lib.mkForce true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      hyprlandPortalPkg
    ];
    config = {
      common = {
        default = [ "hyprland" "gtk" ];
      };
      hyprland = {
        default = [ "hyprland" "gtk" ];
      };
    };
  };
}
