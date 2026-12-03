# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps,
# services run by `brew services`, and a few tools nixpkgs does not package
# (goenv, jenv, ruby-build; rbenv stays beside ruby-build, which it needs).
# Command-line tools come from home/packages.nix instead.
{ username, ... }:
{
  # Installs Homebrew, or adopts the copy that is already there.
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
    # Its fish setup puts Homebrew ahead of everything else on PATH.
    # conf.d/09-homebrew-path.fish adds Homebrew behind Nix and ~/bin instead.
    enableFishIntegration = false;
  };

  homebrew = {
    enable = true;

    brews = [ "goenv" "jenv" "rbenv" "ruby-build" ];
  };
}
