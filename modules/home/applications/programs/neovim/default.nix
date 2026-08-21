{
  flake.modules.homeManager.neovim = { lib, ... }: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = true;
    };

    xdg.configFile."nvim/init.lua".enable = lib.mkForce false;
  };
}
