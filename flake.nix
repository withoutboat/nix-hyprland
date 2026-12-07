{
  description = "Hyprland NixOS and Home Manager modules";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, hyprland, ... }: {
    nixosModules = {
      default = import ./modules/nixos { inherit hyprland; };
      hyprland = self.nixosModules.default;
    };

    homeManagerModules = {
      swappy = import ./modules/swappy.nix;
      default = import ./modules { inherit hyprland; };
    };
  };
}
