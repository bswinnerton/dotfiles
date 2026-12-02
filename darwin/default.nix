{ pkgs, username, ... }:
{
  imports = [ ./homebrew.nix ./defaults.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.primaryUser = username;
  system.stateVersion = 6;
  users.users.${username}.home = "/Users/${username}";

  # Put Nix-installed programs on fish's PATH and list fish in /etc/shells.
  # Choosing it as the login shell is still a manual `chsh`.
  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];
}
