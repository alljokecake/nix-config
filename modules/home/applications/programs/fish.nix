{
  flake.modules.homeManager.fish =
    { pkgs, ... }:
    {
      programs.fish = {
        enable = true;

        plugins = [
          {
            name = "z";
            src = pkgs.fishPlugins.z.src;
          }
        ];

        shellAliases = {
          j = "z";
        };

        interactiveShellInit = ''
          set fish_greeting
          fish_vi_key_bindings

          bind -M insert -m default \cf backward-char force-repaint

          set fish_cursor_default block
          set fish_cursor_insert block
          set fish_cursor_replace_one block
          set fish_cursor_visual block


          if status is-interactive
          and not set -q TMUX
            tmux new-session -A -s genesis
          end


          function fish_mode_prompt
              # Disable vi mode indicators
          end


          # Prompt colors
          set --global fish_color_cwd magenta

          set fish_color_command blue
          set fish_color_param cyan


          # Jujutsu prompt
          function fish_jj_prompt --description "Print Jujutsu status"
              jj root --quiet >/dev/null 2>&1
              or return 1

              set -l change_id (jj log -r @ --no-graph -T 'change_id.short()' 2>/dev/null)
              set -l description (jj log -r @ --no-graph -T 'description.first_line()' 2>/dev/null)
              set -l empty (jj log -r @ --no-graph -T 'empty' 2>/dev/null)
              set -l conflict (jj log -r @ --no-graph -T 'conflict' 2>/dev/null)
              set -l bookmarks (jj log -r @ --no-graph -T 'bookmarks' 2>/dev/null)

              # Change ID
              set_color cyan
              printf ' @%s' $change_id

              # Bookmarks
              if test -n "$bookmarks"
                  printf ' %s' $bookmarks
              end

              # Status
              if test "$empty" = "true"
                  set_color yellow
                  printf ' (empty'

                  if test -z "$description"
                      printf ' no-description'
                  end

                  if test "$conflict" = "true"
                      printf ' conflict'
                  end

                  printf ')'

              else if test -z "$description"
                  set_color yellow
                  printf ' (no-description'

                  if test "$conflict" = "true"
                      printf ' conflict'
                  end

                  printf ')'

              else if test "$conflict" = "true"
                  set_color yellow
                  printf ' (conflict)'
              end

              set_color normal
          end


          # Try jj first, then other VCSs.
          # Return success only when a VCS prompt was printed.
          function fish_vcs_prompt --description "Print all vcs prompts"
              fish_jj_prompt $argv
              and return 0

              fish_git_prompt $argv
              and return 0

              fish_hg_prompt $argv
              and return 0

              fish_fossil_prompt $argv
              and return 0

              return 1
          end


          # Prompt
          function fish_prompt
              set -l pwd (prompt_pwd)

              # Working directory
              set_color magenta
              printf '%s' $pwd

              fish_vcs_prompt

              # Prompt arrow
              set_color white
              printf '  '

              set_color normal
          end


          direnv hook fish | source
          jj util completion fish | source
        '';
      };
    };
}
