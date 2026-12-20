# {
#   pkgs,
#   ...
# }:
# {
#   programs.alacritty = {
#     enable = true;
#
#     settings = {
#       colors = {
#         primary = {
#           background = "#002b36";
#           foreground = "#eee8d5";
#           dim_foreground = "#839496";
#           bright_foreground = "#fdf6e3";
#         };
#
#         cursor = {
#           text = "#002b36";
#           cursor = "#cb4b16";
#         };
#
#         vi_mode_cursor = {
#           text = "#002b36";
#           cursor = "#268bd2";
#         };
#
#         selection = {
#           text = "#fdf6e3";
#           background = "#586e75";
#         };
#
#         normal = {
#           black = "#073642";
#           red = "#dc322f";
#           green = "#859900";
#           yellow = "#b58900";
#           blue = "#268bd2";
#           magenta = "#6c71c4";
#           cyan = "#2aa198";
#           white = "#eee8d5";
#         };
#
#         bright = {
#           black = "#586e75";
#           red = "#cb4b16";
#           green = "#859900";
#           yellow = "#b58900";
#           blue = "#268bd2";
#           magenta = "#6c71c4";
#           cyan = "#2aa198";
#           white = "#fdf6e3";
#         };
#
#         dim = {
#           black = "#002b36";
#           red = "#8f2926";
#           green = "#657500";
#           yellow = "#876500";
#           blue = "#1e6599";
#           magenta = "#55599a";
#           cyan = "#217d77";
#           white = "#93a1a1";
#         };
#
#         search = {
#           matches = {
#             foreground = "#002b36";
#             background = "#b58900";
#           };
#
#           focused_match = {
#             foreground = "#002b36";
#             background = "#cb4b16";
#           };
#         };
#
#         hints = {
#           start = {
#             foreground = "#002b36";
#             background = "#b58900";
#           };
#
#           end = {
#             foreground = "#002b36";
#             background = "#93a1a1";
#           };
#         };
#
#         line_indicator = {
#           foreground = "#eee8d5";
#           background = "#586e75";
#         };
#
#         footer_bar = {
#           foreground = "#eee8d5";
#           background = "#073642";
#         };
#       };
#
#       cursor = {
#         style = {
#           shape = "Block";
#           blinking = "Always";
#         };
#
#         blink_timeout = 0;
#       };
#
#       font = {
#         size = 18;
#
#         normal = {
#           family = "Hasklug Nerd Font Propo";
#           style = "Regular";
#         };
#       };
#
#       mouse = {
#         hide_when_typing = true;
#
#         bindings = [
#           {
#             mouse = "WheelUp";
#             mods = "Control";
#             action = "IncreaseFontSize";
#           }
#           {
#             mouse = "WheelDown";
#             mods = "Control";
#             action = "DecreaseFontSize";
#           }
#         ];
#       };
#
#       window = {
#         decorations = "Buttonless";
#         title = " ";
#
#         padding = {
#           x = 15;
#           y = 15;
#         };
#
#         dimensions = {
#           columns = 135;
#           lines = 50;
#         };
#
#         decorations_theme_variant = "None";
#       };
#
#       terminal = {
#         shell.program = "${pkgs.fish}/bin/fish";
#       };
#     };
#   };
# }

# {
#   pkgs,
#   ...
# }:
# {
#   programs.alacritty = {
#     enable = true;
#
#     settings = {
#       colors = {
#         primary = {
#           background = "#eff1f5";
#           foreground = "#4c4f69";
#           dim_foreground = "#8c8fa1";
#           bright_foreground = "#4c4f69";
#         };
#
#         cursor = {
#           text = "#eff1f5";
#           cursor = "#dc8a78";
#         };
#
#         vi_mode_cursor = {
#           text = "#eff1f5";
#           cursor = "#7287fd";
#         };
#
#         selection = {
#           text = "#eff1f5";
#           background = "#dc8a78";
#         };
#
#         normal = {
#           black = "#5c5f77";
#           red = "#d20f39";
#           green = "#40a02b";
#           yellow = "#df8e1d";
#           blue = "#1e66f5";
#           magenta = "#ea76cb";
#           cyan = "#179299";
#           white = "#acb0be";
#         };
#
#         bright = {
#           black = "#6c6f85";
#           red = "#de293e";
#           green = "#49af3d";
#           yellow = "#eea02d";
#           blue = "#456eff";
#           magenta = "#fe85d8";
#           cyan = "#2d9fa8";
#           white = "#bcc0cc";
#         };
#
#         search = {
#           matches = {
#             foreground = "#eff1f5";
#             background = "#6c6f85";
#           };
#
#           focused_match = {
#             foreground = "#eff1f5";
#             background = "#40a02b";
#           };
#         };
#
#         hints = {
#           start = {
#             foreground = "#eff1f5";
#             background = "#df8e1d";
#           };
#
#           end = {
#             foreground = "#eff1f5";
#             background = "#6c6f85";
#           };
#         };
#
#         footer_bar = {
#           foreground = "#eff1f5";
#           background = "#6c6f85";
#         };
#
#         indexed_colors = [
#           {
#             index = 16;
#             color = "#fe640b";
#           }
#           {
#             index = 17;
#             color = "#dc8a78";
#           }
#         ];
#       };
#
#       cursor = {
#         style = {
#           shape = "Block";
#           blinking = "Always";
#         };
#
#         blink_timeout = 0;
#       };
#
#       font = {
#         size = 18;
#
#         normal = {
#           family = "Hasklug Nerd Font Propo";
#           style = "Regular";
#         };
#       };
#
#       mouse = {
#         hide_when_typing = true;
#
#         bindings = [
#           {
#             mouse = "WheelUp";
#             mods = "Control";
#             action = "IncreaseFontSize";
#           }
#           {
#             mouse = "WheelDown";
#             mods = "Control";
#             action = "DecreaseFontSize";
#           }
#         ];
#       };
#
#       window = {
#         decorations = "Full";
#         title = " ";
#
#         padding = {
#           x = 15;
#           y = 15;
#         };
#
#         dimensions = {
#           columns = 135;
#           lines = 50;
#         };
#
#         decorations_theme_variant = "Light";
#       };
#
#       terminal = {
#         shell.program = "${pkgs.fish}/bin/fish";
#       };
#     };
#   };
# }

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
          background = "#282c34";
          foreground = "#abb2bf";
          dim_foreground = "#828997";
          bright_foreground = "#dcdfe4";
        };

        cursor = {
          text = "#282c34";
          cursor = "#d19a66";
        };

        vi_mode_cursor = {
          text = "#282c34";
          cursor = "#61afef";
        };

        selection = {
          text = "#abb2bf";
          background = "#3e4451";
        };

        normal = {
          black = "#282c34";
          red = "#e06c75";
          green = "#98c379";
          yellow = "#e5c07b";
          blue = "#61afef";
          magenta = "#c678dd";
          cyan = "#56b6c2";
          white = "#abb2bf";
        };

        bright = {
          black = "#5c6370";
          red = "#e06c75";
          green = "#98c379";
          yellow = "#e5c07b";
          blue = "#61afef";
          magenta = "#c678dd";
          cyan = "#56b6c2";
          white = "#dcdfe4";
        };

        dim = {
          black = "#21252b";
          red = "#a34f56";
          green = "#71915b";
          yellow = "#ab905c";
          blue = "#4983b3";
          magenta = "#955aa6";
          cyan = "#408891";
          white = "#828997";
        };

        search = {
          matches = {
            foreground = "#dcdfe4";
            background = "#40546b";
          };

          focused_match = {
            foreground = "#282c34";
            background = "#61afef";
          };
        };

        hints = {
          start = {
            foreground = "#282c34";
            background = "#61afef";
          };

          end = {
            foreground = "#abb2bf";
            background = "#3e4451";
          };
        };

        line_indicator = {
          foreground = "#abb2bf";
          background = "#3e4451";
        };

        footer_bar = {
          foreground = "#abb2bf";
          background = "#2c313a";
        };

        indexed_colors = [
          {
            index = 16;
            color = "#d19a66";
          }
          {
            index = 17;
            color = "#be5046";
          }
        ];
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

        bold = {
          family = "Hasklug Nerd Font Propo";
          style = "Bold";
        };

        italic = {
          family = "Hasklug Nerd Font Propo";
          style = "Regular";
        };

        bold_italic = {
          family = "Hasklug Nerd Font Propo";
          style = "Bold";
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
        title = " ";

        padding = {
          x = 15;
          y = 15;
        };

        dimensions = {
          columns = 135;
          lines = 50;
        };

        decorations_theme_variant = "None";
      };

      terminal = {
        shell.program = "${pkgs.fish}/bin/fish";
      };
    };
  };
}
