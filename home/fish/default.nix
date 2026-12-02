{ pkgs, linkFiles, ... }:
{
  home.packages = [ pkgs.fish ];

  # ~/.config/fish/config.fish is left unmanaged on purpose: installers that
  # append to it (Docker Desktop does) can, and nothing here depends on it.
  xdg.configFile = linkFiles "fish" ./config;
}
