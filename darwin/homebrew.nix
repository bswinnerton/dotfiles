# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps,
# services run by `brew services`, and a few tools nixpkgs does not package
# (goenv, jenv, ruby-build) or currently fails to build (kcat).
# Command-line tools come from home/packages.nix instead.
{ username, ... }:
{
  # Installs Homebrew, or adopts the copy that is already there.
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;

    brews = [ "goenv" "jenv" "kcat" "rbenv" "ruby-build" ];

    casks = [ "ngrok" ];
  };
}
