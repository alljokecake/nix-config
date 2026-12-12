{
  networking.hostName = "foo";
  system.primaryUser = "ilhan";
  home-manager.users.ilhan = import ../home/ilhan.nix;
}
