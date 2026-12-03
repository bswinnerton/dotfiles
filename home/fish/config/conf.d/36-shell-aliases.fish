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
# Fetch the dotfiles, apply them, and start from a clean terminal.
function reload
  git -C ~/.dotfiles pull --ff-only; or return
  if test (uname) = Darwin
    sudo darwin-rebuild switch --flake ~/.dotfiles; or return
  else
    home-manager switch --flake ~/.dotfiles#(uname -m)-linux; or return
  end
  for file in ~/.config/fish/conf.d/*.fish
    source $file
  end
  test -f ~/.config/fish/config.fish; and source ~/.config/fish/config.fish
  redraw
end
alias vim "nvim"
