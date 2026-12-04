{ lib, pkgs, username, ... }:
{
  imports = [ ./homebrew.nix ./defaults.nix ];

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
