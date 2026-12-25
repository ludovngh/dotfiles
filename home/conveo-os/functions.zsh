# Layouts adapted from Omarchy (MIT, https://github.com/basecamp/omarchy)

# Open files, or the current directory, in Neovim
n() { nvim "${@:-.}" }

# Pick a file with fzf and open it in the editor
eff() {
    local file
    file=$(fzf --preview 'bat --style=numbers --color=always {}') && ${=EDITOR} "$file"
}

# Dev layout in tmux: editor, one or two agents on the right, terminal below
tdl() {
    [[ -n "$1" && $# -le 2 ]] || { echo "Usage: tdl <claude|codex|...> [<second agent>]"; return 1; }
    [[ -n "$TMUX" ]] || { echo "Start tmux first (t)."; return 1; }

    local editor="$TMUX_PANE" agent second
    tmux rename-window -t "$editor" "${PWD:t}"
    tmux split-window -v -l 15% -t "$editor" -c "$PWD"
    agent=$(tmux split-window -h -l 30% -t "$editor" -c "$PWD" -P -F '#{pane_id}')
    if [[ -n "$2" ]]; then
        second=$(tmux split-window -v -t "$agent" -c "$PWD" -P -F '#{pane_id}')
        tmux send-keys -t "$second" "$2" C-m
    fi
    tmux send-keys -t "$agent" "$1" C-m
    tmux send-keys -t "$editor" "$EDITOR ." C-m
    tmux select-pane -t "$editor"
}

# The same layout in herdr
hdl() {
    [[ -n "$1" && $# -le 2 ]] || { echo "Usage: hdl <claude|codex|...> [<second agent>]"; return 1; }
    [[ -n "$HERDR_PANE_ID" ]] || { echo "Start herdr first."; return 1; }

    local editor="$HERDR_PANE_ID" agent second
    _hdl_split() {
        herdr pane split "$1" --direction "$2" --ratio "$3" --cwd "$PWD" --no-focus | jq -r '.result.pane.pane_id'
    }
    herdr tab rename "$HERDR_TAB_ID" "${PWD:t}" >/dev/null
    _hdl_split "$editor" down 0.85 >/dev/null
    agent=$(_hdl_split "$editor" right 0.7)
    if [[ -n "$2" ]]; then
        second=$(_hdl_split "$agent" down 0.5)
        herdr pane run "$second" "$2" >/dev/null
    fi
    unfunction _hdl_split
    herdr pane run "$agent" "$1" >/dev/null
    herdr pane run "$editor" "$EDITOR ." >/dev/null
}

# terminal-browser runs headless here while Ghostty on the Mac draws at 2x, and
# herdr drops frames over 32 MiB, so render at half size inside it.
if (( $+commands[terminal-browser] )); then
    export TERMINAL_BROWSER_DISPLAY_SCALE=2
    [[ -n "$HERDR_ENV" ]] && export TERMINAL_BROWSER_RENDER_SCALE=0.5
fi
