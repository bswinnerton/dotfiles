# The personal layer: what belongs only on my own machines. Neptune tooling,
# personal accounts, and things a work computer should not have.
{ lib, pkgs, linkFiles, ... }:
{
  imports = [ ./agents.nix ];

  home.packages = with pkgs; [
    ansible
    bgpq3
    gh
    imagemagick
  ];

  home.file = lib.mkMerge [
    (linkFiles "bin" ./bin/scripts)
    (linkFiles ".tmuxinator" ./tmuxinator)
    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (linkFiles "bin" ./bin/darwin))
  ];

  # Import this userscript into the browser by hand.
  xdg.configFile = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (linkFiles "tampermonkey" ./tampermonkey);
}
