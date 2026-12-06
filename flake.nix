{
  description = "Minimal Hyprland Home Manager module";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, hyprland, ... }: {
    homeManagerModules = {
      swappy = import ./modules/swappy.nix;
      default = import ./modules { inherit hyprland; };
    };
  };
}
