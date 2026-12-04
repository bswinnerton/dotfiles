if not status is-interactive
  return
end

alias be "bundle exec"
alias gti "git"
if test (uname) = Darwin
  alias ls "ls -GpF"
else
  alias ls "ls --color=auto -pF"
end
alias redraw "stty sane; clear"
# Fetch the dotfiles, apply them, and start from a clean terminal. A machine
# built by another flake (a work machine, see the README) sets dotfiles_flake to
# that checkout, and dotfiles_flake_args to anything else the switch needs.
function reload
  set -q dotfiles_flake; or set -l dotfiles_flake ~/.dotfiles
  git -C $dotfiles_flake pull --ff-only; or return
  if test (uname) = Darwin
    sudo darwin-rebuild switch --flake $dotfiles_flake $dotfiles_flake_args; or return
  else
    home-manager switch --flake $dotfiles_flake#(uname -m)-linux $dotfiles_flake_args; or return
  end
  for file in ~/.config/fish/conf.d/*.fish
    source $file
  end
  test -f ~/.config/fish/config.fish; and source ~/.config/fish/config.fish
  redraw
end
alias vim "nvim"
