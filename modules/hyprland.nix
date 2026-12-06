{ hyprlandPkg, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    package = hyprlandPkg;
    # XDPH is installed through xdg.portal.extraPortals in portal.nix.
    # Keep Home Manager from applying its own Hyprland override to this
    # package: the Hyprland flake already provides the matching portal.
    portalPackage = null;
    systemd.enable = false;
  };
}
