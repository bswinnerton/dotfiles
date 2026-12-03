# Files that only make sense on a Mac. On Linux this module does nothing.
{ lib, pkgs, ... }:
{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    home.file = {
      ".hammerspoon/init.lua".source = ./hammerspoon/init.lua;
      ".gnupg/gpg-agent.conf".text = "pinentry-program ${pkgs.pinentry_mac}/bin/pinentry-mac\n";
    };
  };
}
