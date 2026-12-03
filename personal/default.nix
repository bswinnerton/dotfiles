# The personal layer: what belongs only on my own machines. Neptune tooling,
# personal accounts, and things a work computer should not have.
{ config, lib, pkgs, linkFiles, ... }:
{
  imports = [ ./agents.nix ];

  home.packages = with pkgs; [
    ansible
    bgpq3
    gh
    imagemagick
  ] ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
    libvirt
    mas
  ];

  home.file = lib.mkMerge [
    (linkFiles "bin" ./bin/scripts)
    (linkFiles ".tmuxinator" ./tmuxinator)
    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (linkFiles "bin" ./bin/darwin))
    # Rex, the terminal, puts its `rex` command on the PATH only inside its own
    # terminals. This is the same copy, for anything started elsewhere, such as
    # an agent that needs to read a terminal. Rex installs and updates itself.
    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      "bin/rex".source = config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex";
    })
  ];

  # Import this userscript into the browser by hand.
  xdg.configFile = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (linkFiles "tampermonkey" ./tampermonkey);
}
