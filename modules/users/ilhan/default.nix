{ config, ... }:
let
  hm = config.flake.modules.homeManager;
in
{
  flake.modules.homeManager.ilhan = {
    imports = [
      ./_profile.nix
      ./_packages.nix

      hm.git

      hm.fish
      hm.tmux
      hm.jujutsu
      hm.neovim
      hm.direnv

      hm.alacritty
    ];
    # see https://github.com/nix-community/home-manager/pull/9272
    programs.man.generateCaches = false;
  };
}
