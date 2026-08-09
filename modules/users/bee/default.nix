{
  flake.modules.homeManager.bee = {
    imports = [
      ./_profile.nix
      ./_packages.nix
    ];
  };
}
