{
  description = "Hyprland NixOS and Home Manager modules";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, hyprland, stylix, ... }: {
    nixosModules = {
      default = {
        imports = [
          stylix.nixosModules.stylix
          (import ./modules/nix.nix { inherit hyprland; })
        ];
      };
      hyprland = self.nixosModules.default;
    };

    homeManagerModules = {
      stylix = stylix.homeModules.stylix;
      theme = import ./modules/theme.nix;
      theme-scripts = import ./modules/theme-scripts.nix;
      swappy = import ./modules/swappy.nix;
      default = import ./modules/home-manager.nix { inherit hyprland stylix; };
    };
  };
}
