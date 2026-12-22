{
  description = "Dendritic Hyprland Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    wrappers.url = "github:nix-community/nix-wrapper-modules";
  };

  outputs = {
    self,
    nixpkgs,
    wrappers,
  } @ inputs: let
    system = "x86_64-linux";

    pkgs = import nixpkgs {inherit system;};

    # Set of pacakges that hyprland depends on
    # runtimePkgs = with pkgs; [
    #   foot
    #   waybar
    # ];

    runtimePkgsDefault = {
      inherit
        (pkgs)
        foot
        waybar
        nemo
        wayvnc
        ;
    }; # {foot = pkgs.foot, waybar = pkgs.waybar, ...} // {waybar = something, foo = bar} = {foot = pkgs.foot, waybar = something, foo = bar, ...}

    mkWrapper = {
      pkgs,
      package,
      runtimePkgs ? {},
      env,
      flags,
    }: (wrappers.lib.wrapPackage ({...}: {
      inherit pkgs package env flags;

      runtimePkgs = builtins.attrValues (runtimePkgsDefault // runtimePkgs);
    }));
  in {
    packages.${system} = {
      default = pkgs.lib.makeOverridable mkWrapper {
        inherit pkgs;
        package = pkgs.hyprland;
        env."HYPRLAND_ROOT" = ./.;
        flags."--config" = ./hyprland.lua;
      };
    };
  };
}

