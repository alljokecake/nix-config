{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (inputs) home-manager nix-darwin nixpkgs;

  mkDarwin =
    host:
    nix-darwin.lib.darwinSystem {
      specialArgs = { inherit inputs; };
      modules = [
        home-manager.darwinModules.home-manager
        ../home
        ../system/darwin
        host
      ];
    };
in
{
  flake = {
    darwinConfigurations = {
      dakota = mkDarwin ../hosts/dakota.nix;
      foo = mkDarwin ../hosts/foo.nix;
    };

    nixosConfigurations.hive = nixpkgs.lib.nixosSystem {
      modules = [
        home-manager.nixosModules.home-manager
        ../home
        ../hosts/hive.nix
      ];
    };

    checks.aarch64-darwin = lib.mapAttrs' (
      name: host: lib.nameValuePair "darwin-${name}" host.config.system.build.toplevel
    ) config.flake.darwinConfigurations;
    checks.x86_64-linux.nixos-hive = config.flake.nixosConfigurations.hive.config.system.build.toplevel;
  };
}
