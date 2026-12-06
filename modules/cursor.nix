{ pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    package = pkgs.breeze-hacked-cursor-theme;
    name = "Breeze_Hacked";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true;
  };
}
