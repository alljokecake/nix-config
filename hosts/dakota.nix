{
  networking.hostName = "dakota";
  system.primaryUser = "ilhan";
  home-manager.users.ilhan = import ../home/ilhan.nix;
}
