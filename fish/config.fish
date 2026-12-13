
set -g fish_greeting ""

fish_add_path -g ~/.local/bin

set -gx EDITOR "code --wait"
set -gx VISUAL "code --wait"

if status is-interactive
    # Cyan-white syntax colours to match the desktop
    set -g fish_color_command 00e5ff
    set -g fish_color_param e6fcff
    set -g fish_color_quote 9ff6ff
    set -g fish_color_comment 6fa9b4
    set -g fish_color_error ff4d5e
    set -g fish_color_operator 9ff6ff
    set -g fish_color_redirection 9ff6ff
    set -g fish_color_autosuggestion 3b5862
    set -g fish_color_valid_path --underline
    set -g fish_pager_color_prefix 00e5ff
    set -g fish_pager_color_progress 6fa9b4
end

