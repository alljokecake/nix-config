{
  flake.modules.homeManager.alacritty =
    {
      pkgs,
      ...
    }:
    {
      programs.alacritty = {
        enable = true;

        settings = {
          colors = {
            primary = {
              background = "#282828";
              foreground = "#ebdbb2";
            };
            cursor = {
              text = "#282828";
              cursor = "#fe8019";
            };
            normal = {
              black = "#282828";
              red = "#fb4934";
              green = "#b8bb26";
              yellow = "#fabd2f";
              blue = "#83a598";
              magenta = "#d3869b";
              cyan = "#8ec07c";
              white = "#a89984";
            };
            bright = {
              black = "#928374";
              red = "#fb4934";
              green = "#b8bb26";
              yellow = "#fabd2f";
              blue = "#83a598";
              magenta = "#d3869b";
              cyan = "#8ec07c";
              white = "#ebdbb2";
            };
          };
          cursor = {
            style = {
              shape = "Block";
              blinking = "Always";
            };

            blink_timeout = 0;
          };

          font = {
            size = 18;

            normal = {
              family = "Hasklug Nerd Font Propo";
              style = "Regular";
            };
          };

          mouse = {
            hide_when_typing = true;

            bindings = [
              {
                mouse = "WheelUp";
                mods = "Control";
                action = "IncreaseFontSize";
              }
              {
                mouse = "WheelDown";
                mods = "Control";
                action = "DecreaseFontSize";
              }
            ];
          };

          window = {
            decorations = "Buttonless";

            padding = {
              x = 15;
              y = 15;
            };

            dimensions = {
              columns = 135;
              lines = 50;
            };

            decorations_theme_variant = "Dark";
          };

          terminal = {
            shell.program = "${pkgs.fish}/bin/fish";
          };
        };
      };
    };
}
