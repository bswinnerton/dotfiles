# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps,
# services run by `brew services`, and ruby-build, which nixpkgs does not
# package (rbenv stays beside ruby-build, which it needs).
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

    brews = [ "rbenv" "ruby-build" ];
  };
}
