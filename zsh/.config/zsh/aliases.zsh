# Aliases. Loaded after oh-my-zsh, so these override its defaults.

alias art="php artisan"
alias pa="php artisan"
alias c=claude
alias cy="claude --dangerously-skip-permissions"
alias co=code
[[ -d ~/Projects ]] && alias q="cd ~/Projects"
alias la=tree

# bat is called `batcat` on Debian/Ubuntu.
if (( $+commands[bat] )); then
  _bat=bat
elif (( $+commands[batcat] )); then
  _bat=batcat
fi
if [[ -n $_bat ]]; then
  alias cat="$_bat"
  (( $+commands[fzf] )) && alias fb="fzf --preview '$_bat --color=always --style=numbers --line-range=:500 {}'"
fi
unset _bat

[[ -x ~/tmux-sessionizer.sh ]] && alias tmux-session="~/tmux-sessionizer.sh"

# Git
alias gc="git commit -m"
alias gca="git commit -a -m"
alias gp="git push origin HEAD"
alias gpu="git pull origin"
alias gst="git status"
alias gdiff="git diff"
alias gco="git checkout"
alias gb='git branch'
alias gba='git branch -a'
alias gadd='git add'
alias ga='git add -p'
alias gcoall='git checkout -- .'
alias gr='git remote'
alias gre='git reset'
