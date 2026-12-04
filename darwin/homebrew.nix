# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps, and
# ruby-build, which nixpkgs does not package (rbenv stays beside ruby-build,
# which it needs).
# Command-line tools come from home/packages.nix instead.
{ config, lib, username, ... }:
{
  # Installs Homebrew, or adopts the copy that is already there.
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
    # These would put Homebrew first on PATH; it goes last, below.
    enableBashIntegration = false;
    enableFishIntegration = false;
    enableZshIntegration = false;
  };

  environment.systemPath = lib.mkAfter [
    "${config.homebrew.prefix}/bin"
    "${config.homebrew.prefix}/sbin"
  ];

  homebrew = {
    enable = true;

    brews = [ "rbenv" "ruby-build" ];
  };
}
