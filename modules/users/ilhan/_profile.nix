{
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
    ui.editor = "nvim";
    signing = {
      backend = "ssh";
      behavior = "own";
      key = "~/.ssh/id_ed25519_signing";
    };
  };

  home.file.".ssh/allowed_signers".text = ''
    71264811+alljokecake@users.noreply.github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHL2GoRo+2FrQlmYsnacPGr57xdRkh2kvH1Zdg0Qypmn
  '';
}
