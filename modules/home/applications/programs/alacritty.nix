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
    };
}

# {
#   flake.modules.homeManager.alacritty =
#     {
#       pkgs,
#       ...
#     }:
#     {
#       programs.alacritty = {
#         enable = true;
#
#         settings = {
#           colors = {
#             primary = {
#               background = "#242424";
#               foreground = "#ebdbb2";
#             };
#             cursor = {
#               text = "#282828";
#               cursor = "#fe8019";
#             };
#             normal = {
#               black = "#282828";
#               red = "#fb4934";
#               green = "#b8bb26";
#               yellow = "#fabd2f";
#               blue = "#83a598";
#               magenta = "#d3869b";
#               cyan = "#8ec07c";
#               white = "#a89984";
#             };
#             bright = {
#               black = "#928374";
#               red = "#fb4934";
#               green = "#b8bb26";
#               yellow = "#fabd2f";
#               blue = "#83a598";
#               magenta = "#d3869b";
#               cyan = "#8ec07c";
#               white = "#ebdbb2";
#             };
#           };
#           cursor = {
#             style = {
#               shape = "Block";
#               blinking = "Always";
#             };
#
#             blink_timeout = 0;
#           };
#
#           font = {
#             size = 18;
#
#             normal = {
#               family = "Hasklug Nerd Font Propo";
#               # family = "DejaVuSansM Nerd Font Propo";
#               style = "Regular";
#             };
#           };
#
#           mouse = {
#             hide_when_typing = true;
#
#             bindings = [
#               {
#                 mouse = "WheelUp";
#                 mods = "Control";
#                 action = "IncreaseFontSize";
#               }
#               {
#                 mouse = "WheelDown";
#                 mods = "Control";
#                 action = "DecreaseFontSize";
#               }
#             ];
#           };
#
#           window = {
#             decorations = "Full";
#             title = " ";
#
#             padding = {
#               x = 15;
#               y = 15;
#             };
#
#             dimensions = {
#               columns = 135;
#               lines = 50;
#             };
#
#             decorations_theme_variant = "Light";
#           };
#
#           terminal = {
#             shell.program = "${pkgs.fish}/bin/fish";
#           };
#         };
#       };
#     };
# }

# {
#   flake.modules.homeManager.alacritty =
#     {
#       pkgs,
#       ...
#     }:
#     {
#       programs.alacritty = {
#         enable = true;
#
#         settings = {
#           colors = {
#             primary = {
#               background = "#d6d8c8";
#               foreground = "#242820";
#               dim_foreground = "#656d5d";
#               bright_foreground = "#3b4d25";
#             };
#
#             cursor = {
#               text = "#242820";
#               cursor = "#fe8019";
#             };
#
#             vi_mode_cursor = {
#               text = "#d6d8c8";
#               cursor = "#43671c";
#             };
#
#             selection = {
#               text = "#242820";
#               background = "#c8bed0";
#             };
#
#             normal = {
#               black = "#656d5d";
#               red = "#9e382c";
#               green = "#43671c";
#               yellow = "#944818";
#               blue = "#184668";
#               magenta = "#466618";
#               cyan = "#103834";
#               white = "#babbb0";
#             };
#
#             bright = {
#               black = "#767e72";
#               red = "#843026";
#               green = "#286440";
#               yellow = "#805412";
#               blue = "#4a3410";
#               magenta = "#4e2d59";
#               cyan = "#444e44";
#               white = "#d6d8c8";
#             };
#
#             dim = {
#               black = "#9aa08e";
#               red = "#843026";
#               green = "#656d5d";
#               yellow = "#605c48";
#               blue = "#444e44";
#               magenta = "#586050";
#               cyan = "#464e44";
#               white = "#c8cac0";
#             };
#
#             search = {
#               matches = {
#                 foreground = "#242820";
#                 background = "#c0d6ca";
#               };
#
#               focused_match = {
#                 foreground = "#242820";
#                 background = "#84c0a4";
#               };
#             };
#
#             hints = {
#               start = {
#                 foreground = "#242820";
#                 background = "#ded0b0";
#               };
#
#               end = {
#                 foreground = "#242820";
#                 background = "#c6d8c0";
#               };
#             };
#
#             line_indicator = {
#               foreground = "#242820";
#               background = "#c6d8b8";
#             };
#
#             footer_bar = {
#               foreground = "#242820";
#               background = "#c8cac0";
#             };
#           };
#
#           cursor = {
#             style = {
#               shape = "Block";
#               blinking = "Always";
#             };
#
#             blink_timeout = 0;
#           };
#
#           font = {
#             size = 18;
#
#             normal = {
#               family = "Hasklug Nerd Font Propo";
#               style = "Regular";
#             };
#           };
#
#           mouse = {
#             hide_when_typing = true;
#
#             bindings = [
#               {
#                 mouse = "WheelUp";
#                 mods = "Control";
#                 action = "IncreaseFontSize";
#               }
#               {
#                 mouse = "WheelDown";
#                 mods = "Control";
#                 action = "DecreaseFontSize";
#               }
#             ];
#           };
#
#           window = {
#             decorations = "Full";
#             title = " ";
#
#             padding = {
#               x = 15;
#               y = 15;
#             };
#
#             dimensions = {
#               columns = 135;
#               lines = 50;
#             };
#
#             decorations_theme_variant = "Light";
#           };
#
#           terminal = {
#             shell.program = "${pkgs.fish}/bin/fish";
#           };
#         };
#       };
#     };
# }
