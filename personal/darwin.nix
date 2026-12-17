# The personal layer on a Mac: apps from Homebrew, the local databases, and
# ./default.nix for $HOME.
{ config, lib, pkgs, username, ... }:
let
  # PostgreSQL and Redis run as the user, so their data lives in the home folder.
  data = "${config.users.users.${username}.home}/.local/share";
in
{
  imports = [ ./istat-menus.nix ];

  home-manager.users.${username} = {
    imports = [ ./. ];

    # The ollama command, with its server kept running as a launch agent so
    # `ollama run` works from any terminal. It listens on this Mac only.
    services.ollama = {
      enable = true;
      # Keep a large-context model on the GPU. Flash attention enables an 8-bit
      # KV cache, which roughly halves the memory the context needs, and one
      # model at a time avoids overcommitting unified memory. Without these a
      # 256K context spills onto the CPU and the machine swaps.
      environmentVariables = {
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";
        OLLAMA_MAX_LOADED_MODELS = "1";
      };
    };
  };

  # Installs Homebrew, or adopts the copy that is already there.
  nix-homebrew = {
    enable = true;
    user = username;
    autoMigrate = true;
    # These would put Homebrew first on PATH; darwin/homebrew.nix puts it last.
    enableBashIntegration = false;
    enableFishIntegration = false;
    enableZshIntegration = false;
  };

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

  # Xcode comes from the App Store (masApps below). It cannot build until it
  # is the selected developer directory, its license is agreed to and it has
  # installed its own components. The iOS simulator is a separate download,
  # made as the user. This step runs before the switch records the new system
  # as current, so a failure here must not end it.
  system.activationScripts.postActivation.text = lib.mkAfter ''
    if [ -d /Applications/Xcode.app ]; then
      echo >&2 "setting up Xcode..."
      asUser() {
        /bin/launchctl asuser "$(/usr/bin/id -u ${username})" \
          /usr/bin/sudo -u ${username} --set-home "$@"
      }
      {
        /usr/bin/xcode-select -s /Applications/Xcode.app &&
        /usr/bin/xcodebuild -license accept &&
        /usr/bin/xcodebuild -runFirstLaunch &&
        { asUser /usr/bin/xcrun simctl list runtimes | /usr/bin/grep iOS >/dev/null ||
          asUser /usr/bin/xcodebuild -downloadPlatform iOS; }
      } || echo >&2 "warning: Xcode setup did not finish"
    fi
  '';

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
      "docker-desktop"
      "firefox"
      "google-chrome"
      "hammerspoon"
      "handy"
      "rectangle"
      "rex-app"
      "slack"
      "spotify"
      "wireshark-app"
      "zoom"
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
      "Xcode" = 497799835;
    };
  };

  # Rex, the terminal, keeps its settings in macOS preferences rather than a
  # file. These are the ones chosen in its settings window; it keeps the rest,
  # such as window positions and saved hosts, for itself. Each Mac's host file
  # sets its own name on the tailnet. Reopen Rex after a switch to see changes.
  system.defaults.CustomUserPreferences."com.superlogical.rex" = {
    "Workspace.darkThemeID" = "ink-meridian";
    "Workspace.lightThemeID" = "terracotta-noon";
    "Workspace.terminalFontName" = "Geist Mono";
    "Workspace.terminalFontPointSize" = 13;
    "Workspace.sshAgentChoice" = "1password";
    "Workspace.activityGrouping" = "priority";
    "Workspace.appIconVisibility" = "dockOnly";
    "Workspace.tabIconTintMode" = "off";
    "rex.agents.names-sessions" = true;
    "rex.client.remoteControl" = true;
    "rex.server.tailnet-enabled" = true;
    "rex.server.automatic-restart-enabled" = true;
  };
}
