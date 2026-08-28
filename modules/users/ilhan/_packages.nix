{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ripgrep
    jujutsu
    jq
    curlMinimal
    tree
    fd
    skim
  ];
}
