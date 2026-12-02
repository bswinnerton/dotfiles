# Homebrew still supplies what Nix cannot on a Mac: apps, App Store apps,
# services run by `brew services`, and a few tools nixpkgs does not package
# (goenv, jenv, ruby-build) or currently fails to build (kcat).
# Command-line tools come from home/packages.nix instead.
{ lib, isWork, username, ... }:
{
  # Installs Homebrew, or adopts the copy that is already there.
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;

    brews =
      [ "goenv" "jenv" "kcat" "rbenv" "ruby-build" ]
      ++ lib.optionals (!isWork) [ "libvirt" "mas" "postgresql@18" "redis" "tailscale" ];

    casks =
      [ "ngrok" ]
      ++ lib.optionals (!isWork) [
        "1password"
        "1password-cli"
        "chatgpt"
        "claude"
        "cleanshot"
        "docker-desktop"
        "firefox"
        "google-chrome"
        "hammerspoon"
        "handy"
        "istat-menus"
        "raycast"
        "rectangle"
        "slack"
        "spotify"
        "zoom"
      ];

    # Requires being signed in to the App Store.
    masApps = lib.optionalAttrs (!isWork) {
      "1Password for Safari" = 1569813296;
      "Keynote" = 361285480;
      "Numbers" = 361304891;
      "Pages" = 361309726;
      "Things" = 904280696;
    };
  };
}
