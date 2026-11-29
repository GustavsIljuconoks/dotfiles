# Vi mode. (The old `bindkey -v '^L' ...` only did this; it never bound ^L.)
bindkey -v

# Ctrl-L: clear the screen and, inside tmux, the scrollback too.
clear-scrollback-and-screen() {
  zle clear-screen
  [[ -n $TMUX ]] && tmux clear-history
}
zle -N clear-scrollback-and-screen
bindkey -M viins '^L' clear-scrollback-and-screen
bindkey -M vicmd '^L' clear-scrollback-and-screen
