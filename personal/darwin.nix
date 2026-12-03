# The personal layer on a Mac: apps and services from Homebrew, and
# ./default.nix for $HOME.
{ username, ... }:
{
  home-manager.users.${username}.imports = [ ./. ];

  homebrew = {
    brews = [
      "libvirt"
      "mas"
      # Versioned formulae are not linked by default, which would leave psql
      # off the PATH.
      { name = "postgresql@18"; link = true; }
      "redis"
      "tailscale"
    ];

    casks = [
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
    masApps = {
      "1Password for Safari" = 1569813296;
      "Keynote" = 361285480;
      "Numbers" = 361304891;
      "Pages" = 361309726;
      "Things" = 904280696;
    };
  };
}
