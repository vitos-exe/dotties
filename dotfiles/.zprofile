# PATH for login shells. Kept here, not in .zshenv: on macOS /etc/zprofile
# runs path_helper after .zshenv and would move these entries to the end.
typeset -U path
path=(
  ~/bin
  ~/.local/bin
  /opt/homebrew/bin /opt/homebrew/sbin   # macOS; skipped where missing
  /usr/local/bin
  $path
)
