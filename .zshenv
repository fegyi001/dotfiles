export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

# Zsh does not re-read .zshenv after ZDOTDIR changes.
if [[ -r "$ZDOTDIR/.zshenv" ]]; then
  source "$ZDOTDIR/.zshenv"
fi

