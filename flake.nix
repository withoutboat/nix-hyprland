{
  description = "Hyprland NixOS and Home Manager modules";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, hyprland, ... }: {
    nixosModules = {
      default = import ./modules/nix.nix { inherit hyprland; };
      hyprland = self.nixosModules.default;
    };

    homeManagerModules = {
      swappy = import ./modules/swappy.nix;
      default = import ./modules/home-manager.nix { inherit hyprland; };
    };
  };
}
