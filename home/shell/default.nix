# Small rc files that need no more than a place in $HOME.
{ lib, pkgs, ... }:
{
  home.file = {
    ".ctags".source = ./ctags;
    ".gemrc".source = ./gemrc;
    ".irbrc".source = ./irbrc;
    ".pryrc".source = ./pryrc;
    ".psqlrc".source = ./psqlrc;
    ".rspec".source = ./rspec;
  };

  # Compile the italic terminfo entries into ~/.terminfo. Nix's ncurses and the
  # system's can lay that directory out differently, so compile with both.
  home.activation.terminfo = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    for tic in ${pkgs.ncurses}/bin/tic /usr/bin/tic; do
      [ -x "$tic" ] || continue
      run "$tic" -x -o "$HOME/.terminfo" ${./xterm-256color-italic.terminfo}
      run "$tic" -x -o "$HOME/.terminfo" ${./tmux-256color-italic.terminfo}
    done
  '';
}
