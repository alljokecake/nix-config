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

          default-command = [
            "log"
            "--reversed"
          ];
        };
      };
    };

    delta = {
      enable = true;
    };
  };
}
