{
  pkgs,
  ...
}:
{
  programs.brave = {
    enable = true;

    nativeMessagingHosts = [ pkgs.keepassxc ];

    extensions = [
      "eimadpbcbfnmbkopoojfekhnkhdbieeh" # dark reader
      "oboonakemofpalcgghocfoadofidjkkk" # keepassxc
      "pkehgijcmpdhfbdbbnkijodmdjhbjlgp" # privacy badger
      "mcbpblocgmgfnpjjppndjkmgjaogfceg" # fireshot
      "cnjifjpddelmedmihgijeibhnjfabmlf" # obsidian web clipper
      "hfjbmagddngcpeloejdejnfgbamkjaeg" # vimium c
      "elifhakcjgalahccnjkneoccemfahfoa" # markdown here
    ];
  };

  xdg.configFile."vimium-c/settings.json".source = ./vimium-c-settings.json;
}
