{
  programs = {
    jujutsu = {
      enable = true;

      settings = {
        ui = {
          pager = [
            "delta"
            "--side-by-side"
          ];
          diff-formatter = ":git";
          diff-editor = ":builtin";
        };
      };
    };

    delta = {
      enable = true;
    };
  };
}
