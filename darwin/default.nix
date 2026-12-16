{ lib, pkgs, username, ... }:
{
  imports = [ ./homebrew.nix ./defaults.nix ./symbolic-hotkeys.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.primaryUser = username;
  system.stateVersion = 6;

  # Put Nix-installed programs on fish's PATH and list fish in /etc/shells.
  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];

  # Geist Mono, which the Ghostty config asks for. nix-darwin installs every
  # font file in a package, and geist-font holds four families with Geist
  # Mono three times over, so this takes only the Geist Mono OpenType files.
  fonts.packages = [
    (pkgs.runCommand "geist-mono" { } ''
      install -Dm444 -t $out/share/fonts/opentype \
        ${pkgs.geist-font}/share/fonts/opentype/GeistMono-*.otf
    '')
  ];

  # The desktop picture on every display. It is set in the logged-in user's
  # session, so a switch made while nobody is logged in leaves it as it was.
  system.activationScripts.postActivation.text = lib.mkAfter ''
    /bin/launchctl asuser "$(/usr/bin/id -u ${username})" \
      /usr/bin/sudo -u ${username} ${pkgs.desktoppr}/bin/desktoppr \
      ${../home/darwin/backgrounds/preben-nilsen-456842-unsplash.jpg} \
      || echo >&2 "warning: could not set the desktop picture"
  '';

  # nix-darwin only sets the login shell of an account it is told it may
  # manage, and it checks that the account has this number first. The first
  # account on a Mac is 501.
  users.knownUsers = [ username ];
  users.users.${username} = {
    home = "/Users/${username}";
    uid = lib.mkDefault 501;
    shell = pkgs.fish;
  };
}
