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
          background = "#002b36";
          foreground = "#eee8d5";
          dim_foreground = "#839496";
          bright_foreground = "#fdf6e3";
        };

        cursor = {
          text = "#002b36";
          cursor = "#cb4b16";
        };

        vi_mode_cursor = {
          text = "#002b36";
          cursor = "#268bd2";
        };

        selection = {
          text = "#fdf6e3";
          background = "#586e75";
        };

        normal = {
          black = "#073642";
          red = "#dc322f";
          green = "#859900";
          yellow = "#b58900";
          blue = "#268bd2";
          magenta = "#6c71c4";
          cyan = "#2aa198";
          white = "#eee8d5";
        };

        bright = {
          black = "#586e75";
          red = "#cb4b16";
          green = "#859900";
          yellow = "#b58900";
          blue = "#268bd2";
          magenta = "#6c71c4";
          cyan = "#2aa198";
          white = "#fdf6e3";
        };

        dim = {
          black = "#002b36";
          red = "#8f2926";
          green = "#657500";
          yellow = "#876500";
          blue = "#1e6599";
          magenta = "#55599a";
          cyan = "#217d77";
          white = "#93a1a1";
        };

        search = {
          matches = {
            foreground = "#002b36";
            background = "#b58900";
          };

          focused_match = {
            foreground = "#002b36";
            background = "#cb4b16";
          };
        };

        hints = {
          start = {
            foreground = "#002b36";
            background = "#b58900";
          };

          end = {
            foreground = "#002b36";
            background = "#93a1a1";
          };
        };

        line_indicator = {
          foreground = "#eee8d5";
          background = "#586e75";
        };

        footer_bar = {
          foreground = "#eee8d5";
          background = "#073642";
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
        decorations = "Full";
        title = " ";

        padding = {
          x = 15;
          y = 15;
        };

        dimensions = {
          columns = 135;
          lines = 50;
        };

        decorations_theme_variant = "Light";
      };

      terminal = {
        shell.program = "${pkgs.fish}/bin/fish";
      };
    };
  };
}
