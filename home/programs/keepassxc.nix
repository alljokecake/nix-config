# When the settings are non-empty, the configuration file will be linked into
# the Nix store and KeePassXC will report an access error for its
# configuration file. This is expected and can not be fixed in a way that
# aligns with Home Manager's principles. See
# https://github.com/nix-community/home-manager/issues/8257 for more details.

{
  lib,
  pkgs,
  config,
  ...
}:
let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;

  configDir =
    if isDarwin then
      "${config.home.homeDirectory}/Library/Application Support/KeePassXC"
    else
      "${config.xdg.configHome}/keepassxc";

  configFile = "${configDir}/keepassxc.ini";

  settings = {
    General = {
      RememberLastDatabases = true;
      RememberLastKeyFiles = false;
    };

    GUI = {
      ApplicationTheme = "dark";
      CompactMode = true;
      AdvancedSettings = true;
      HidePasswords = true;
      HideUsernames = false;
    };

    Security = {
      ClearClipboard = true;
      ClearClipboardTimeout = 10;

      LockDatabaseIdle = true;
      LockDatabaseIdleSeconds = 300;
      LockDatabaseScreenLock = true;
      LockDatabaseMinimize = false;
    };

    Browser = {
      Enabled = true;
      UpdateBinaryPath = false;
    };

    SSHAgent = {
      Enabled = false;
    };
  };

  settingsFile = (pkgs.formats.ini { }).generate "keepassxc.ini" settings;
in
{
  programs.keepassxc.enable = true;

  home.activation.keepassxc = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run mkdir -p "${configDir}"
    run rm -f "${configFile}"
    run install -m 600 "${settingsFile}" "${configFile}"
  '';
}
