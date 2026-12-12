{
  imports = [
    ../system/nixos/containers.nix
    # TODO: Add the hardware configuration here before deploying hive.
  ];

  networking.hostName = "hive";
  nixpkgs.hostPlatform = "x86_64-linux";
  nixpkgs.config.allowUnfree = false;
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.bee = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "video"
      "wheel"
    ];
  };

  security.sudo.wheelNeedsPassword = false;
  home-manager.users.bee = import ../home/bee.nix;
  system.stateVersion = "26.05";
}
