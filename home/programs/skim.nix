# TODO: Move the coloring to home/ilhan.nix
{
  programs.skim = {
    enable = true;
    defaultOptions = [
      "--border=rounded"
      "--layout=reverse"
      "--color=fg:#abb2bf,bg:#282c34,matched:#61afef,matched_bg:#282c34,current:#dcdfe4,current_bg:#3e4451,current_match:#e5c07b:bold,current_match_bg:#3e4451,spinner:#98c379,info:#5c6370,prompt:#98c379,pointer:#61afef,cursor:#abb2bf,selected:#98c379,header:#828997,border:#4b5263,hl:#61afef,preview-fg:#abb2bf,preview-bg:#282c34,gutter:#282c34"
    ];
  };
}
