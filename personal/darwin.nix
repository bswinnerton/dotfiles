# The personal layer on a Mac: apps from Homebrew, the local databases, and
# ./default.nix for $HOME.
{ config, lib, pkgs, username, ... }:
let
  # PostgreSQL and Redis run as the user, so their data lives in the home folder.
  data = "${config.users.users.${username}.home}/.local/share";
in
{
  home-manager.users.${username}.imports = [ ./. ];

  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_18;
    dataDir = "${data}/postgresql/18";
    # The module creates the cluster with `-U postgres`. A later -U wins, so the
    # superuser is named after the login, which is what psql and Rails expect.
    # launchd sets no locale, which would leave the databases unable to hold
    # anything but ASCII.
    initdbArgs = [ "-U" username "--encoding=UTF8" "--locale=en_US.UTF-8" ];
    # No password for connections from this machine, as with Homebrew's default.
    authentication = ''
      local all all              trust
      host  all all 127.0.0.1/32 trust
      host  all all ::1/128      trust
    '';
  };

  services.redis = {
    enable = true;
    # The module's default listens on every network interface.
    bind = "127.0.0.1 ::1";
    dataDir = "${data}/redis";
  };

  # Redis does not create its own data directory.
  system.activationScripts.extraActivation.text = ''
    /usr/bin/sudo -u ${username} /bin/mkdir -p ${data}/redis
  '';

  # Homebrew has no entry for Rex, so this repository carries one. Rex updates
  # itself once installed; the version there only matters on a new Mac.
  nix-homebrew.taps."bswinnerton/homebrew-dotfiles" = builtins.path {
    path = ./homebrew-tap;
    name = "homebrew-dotfiles";
  };

  homebrew = {
    # The ruby-libvirt gem is built against Homebrew's libvirt. It also brings
    # gmp, which the Ruby compiled on this machine links against.
    brews = [ "libvirt" ];

    casks = [
      "1password"
      "1password-cli"
      "affinity"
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
      "wireshark-app"
      "zoom"
      "bswinnerton/dotfiles/rex"
    ]
    # Tailscale is the app, except on a Mac that runs it as a service instead.
    ++ lib.optional (!config.services.tailscale.enable) "tailscale-app";

    # Requires being signed in to the App Store.
    masApps = {
      "1Password for Safari" = 1569813296;
      "Keynote" = 361285480;
      "Kindle" = 302584613;
      "Numbers" = 361304891;
      "Pages" = 361309726;
      "Speedtest" = 1153157709;
      "Things" = 904280696;
      "WireGuard" = 1451685025;
    };
  };
}
