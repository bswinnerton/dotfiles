# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps,
# ruby-build, which nixpkgs does not package (rbenv stays beside ruby-build,
# which it needs), and the libraries that Ruby and its gems are built against.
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

    brews = [
      "rbenv"
      "ruby-build"
      # Ruby links against gmp when it is installed and then cannot start
      # without it, so it is installed on purpose, not as a leftover dependency.
      "gmp"
    ];
  };
}
