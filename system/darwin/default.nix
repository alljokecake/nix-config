{
  config,
  pkgs,
  inputs,
  ...
}:
let
  username = config.system.primaryUser;
in
{
  imports = [
    inputs.determinate.darwinModules.default
    ./preferences.nix
  ];

  # https://docs.determinate.systems/guides/nix-darwin/#configure-determinate-nix
  determinateNix = {
    enable = true;
    customSettings = {
      eval-cores = 0;
      extra-experimental-features = [ "build-time-fetch-tree" ];
    };
  };

  nix.enable = false;
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = true;
  users.knownUsers = [ username ];
  users.users.${username} = {
    uid = 501;
    home = "/Users/${username}";
    shell = pkgs.fish;
  };

  system.stateVersion = 6;
}
