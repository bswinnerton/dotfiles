# Everything under $HOME. Each directory is one topic: a default.nix that says
# where its files go, next to the files themselves.
{
  imports = [
    ./packages.nix
    ./fish
    ./git
    ./neovim
    ./tmux
    ./bin
    ./darwin
  ];

  home.stateVersion = "26.11";
  programs.home-manager.enable = true;
}
