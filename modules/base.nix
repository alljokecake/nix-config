# TODO: Refactor is probably needed, too much abstraction for no reason at all.
{ config, ... }:
let
  inherit (config.flake.modules) nixos darwin;
in
{
  flake.modules.nixos.base = {
    imports = [
      nixos.containers
      nixos.users
    ];

    nixpkgs.config.allowUnfree = false;

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bak";
    };
  };

  flake.modules.darwin.base = {
    imports = [
      darwin.determinate
      darwin.keyboard
      darwin.systemPreferences
      darwin.users
    ];
    nixpkgs.config.allowUnfree = true;

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bak";
    };
  };
}
