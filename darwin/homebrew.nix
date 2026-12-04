# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps, and
# ruby-build, which nixpkgs does not package (rbenv stays beside ruby-build,
# which it needs).
# Command-line tools come from home/packages.nix instead.
#
# On my own Macs nix-homebrew installs Homebrew itself (personal/darwin.nix);
# a Mac without that layer uses the Homebrew already on it.
{ config, lib, ... }:
{
  environment.systemPath = lib.mkAfter [
    "${config.homebrew.prefix}/bin"
    "${config.homebrew.prefix}/sbin"
  ];

  homebrew = {
    enable = true;

    brews = [ "rbenv" "ruby-build" ];
  };
}
