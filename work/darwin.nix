# The work layer on a Mac: apps from Homebrew, and ./default.nix for $HOME.
{ username, ... }:
{
  home-manager.users.${username}.imports = [ ./. ];

  homebrew.casks = [ "ghostty" ];
}
