{ hyprlandPkg }:
{ pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    settings = import ./settings.nix { inherit pkgs hyprlandPkg; };
    style = builtins.readFile ./style.css;
  };
}
