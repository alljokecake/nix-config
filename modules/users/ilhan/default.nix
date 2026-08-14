{ config, ... }:
let
  hm = config.flake.modules.homeManager;
in
{
  flake.modules.homeManager.ilhan = {
    imports = [
      ./_profile.nix
      ./_packages.nix

      # hm.git

      hm.fish
      hm.neovim
      hm.tmux
      hm.direnv

      hm.alacritty
    ];
  };
}
