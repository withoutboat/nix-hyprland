{
  description = "Minimal Hyprland Home Manager module";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
    hyprland.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, hyprland, ... }@inputs: {
    homeManagerModules = {
      swappy = import ./modules/swappy.nix;
      default = { pkgs, lib, ... }:
      let
        system = pkgs.stdenv.hostPlatform.system;
        hyprlandPkg = hyprland.packages.${system}.hyprland;
        portalPkg = hyprland.packages.${system}.xdg-desktop-portal-hyprland;
      in
      {
        _module.args.hyprlandPkg = hyprlandPkg;

        imports = [
          ./modules/swappy.nix
          ./modules/waybar
        ];

        programs.swappy.enable = true;

        home.packages = [
          pkgs.uwsm
          pkgs.pavucontrol
          pkgs.cliphist
          pkgs.pamixer
          pkgs.hyprsunset
          pkgs.btop
          pkgs.hyprpicker
          pkgs.hyprpolkitagent
          pkgs.hyprpaper
          pkgs.hyprlock
          pkgs.hypridle
          pkgs.wofi
          pkgs.mako
          pkgs.brightnessctl
          pkgs.playerctl
          pkgs.breeze-hacked-cursor-theme
          pkgs.telegram-desktop
          pkgs.xdg-desktop-portal-gtk
          pkgs.procps
        ];

        home.sessionVariables = {
          NIXOS_OZONE_WL = "1";
          ELECTRON_OZONE_PLATFORM_HINT = "auto";
          MOZ_ENABLE_WAYLAND = "1";
          QT_QPA_PLATFORM = "wayland;xcb";
          GDK_BACKEND = "wayland,x11,*";
          SDL_VIDEODRIVER = "wayland";
          CLUTTER_BACKEND = "wayland";
          XDG_CURRENT_DESKTOP = "Hyprland";
          XDG_SESSION_TYPE = "wayland";
          XDG_SESSION_DESKTOP = "Hyprland";
        };

        xdg.portal = {
          # Home Manager's Hyprland module sets this to false when
          # portalPackage is null. This module owns and installs its portal
          # backend explicitly, so keep the portal service enabled.
          enable = lib.mkForce true;
          extraPortals = [
            pkgs.xdg-desktop-portal-gtk
            portalPkg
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

        wayland.windowManager.hyprland = {
          enable = true;
          package = hyprlandPkg;
          # XDPH is installed through xdg.portal.extraPortals below.
          # Keep Home Manager from applying its own Hyprland override to this
          # package: the Hyprland flake already provides the matching portal.
          portalPackage = null;
          systemd.enable = false;
        };

        home.pointerCursor = {
          enable = true;
          package = pkgs.breeze-hacked-cursor-theme;
          name = "Breeze_Hacked";
          size = 24;
          gtk.enable = true;
          x11.enable = true;
          hyprcursor.enable = true;
        };

        xdg.configFile."hypr/hyprland.lua".source = ./lua/hyprland.lua;
        xdg.configFile."hypr/lua".source = ./lua;
      };
    };
  };
}
