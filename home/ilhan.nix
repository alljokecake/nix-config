{ pkgs, ... }:
{
  imports = [
    ./programs/git.nix
    ./programs/fish.nix
    ./programs/tmux
    ./programs/jujutsu.nix
    ./programs/neovim.nix
    ./programs/direnv.nix
    ./programs/alacritty.nix
    ./programs/brave
    ./programs/keepassxc.nix
    ./programs/skim.nix
  ];

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    ripgrep
    jujutsu
    jq
    curlMinimal
    tree
    fd
  ];

  # https://github.com/nix-community/home-manager/pull/9272
  programs.man.generateCaches = false;

  programs.git.settings = {
    user = {
      email = "71264811+alljokecake@users.noreply.github.com";
      name = "alljokecake";
      signingkey = "~/.ssh/id_ed25519_signing.pub";
    };
    gpg = {
      format = "ssh";
      ssh.allowedSignersFile = "~/.ssh/allowed_signers";
    };
    commit.gpgsign = true;
    tag.gpgsign = true;
  };

  programs.jujutsu.settings = {
    user = {
      email = "71264811+alljokecake@users.noreply.github.com";
      name = "alljokecake";
    };
    ui = {
      editor = "nvim";
      merge-editor = "vimdiff";
    };

    colors = {
      "author" = "#dcdfe4";
      "working_copy author" = "#dcdfe4";
    };

    merge-tools.vimdiff.program = "nvim";

    signing = {
      backend = "ssh";
      behavior = "own";
      key = "~/.ssh/id_ed25519_signing";
    };
  };

  programs.delta.options = {
    syntax-theme = "OneHalfDark";
  };

  home.file.".ssh/allowed_signers".text = ''
    71264811+alljokecake@users.noreply.github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHL2GoRo+2FrQlmYsnacPGr57xdRkh2kvH1Zdg0Qypmn
  '';
}
