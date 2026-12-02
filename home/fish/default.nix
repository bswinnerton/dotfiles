{ lib, pkgs, isWork, linkFiles, ... }:
{
  home.packages = [ pkgs.fish ];

  # ~/.config/fish/config.fish is left unmanaged on purpose: installers that
  # append to it (Docker Desktop does) can, and nothing here depends on it.
  xdg.configFile = lib.mkMerge [
    (linkFiles "fish" ./config)
    (lib.mkIf isWork (linkFiles "fish" ./work))
  ];
}
