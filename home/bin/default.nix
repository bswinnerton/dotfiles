# Scripts for ~/bin, which fish puts on PATH.
{ lib, pkgs, linkFiles, ... }:
{
  home.file = lib.mkMerge [
    (linkFiles "bin" ./scripts)
    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      # Written here, not kept as a file, because it sits ahead of the real
      # mosh on PATH and so has to name it in full.
      "bin/mosh" = {
        executable = true;
        text = ''
          #!/bin/sh
          exec ${pkgs.mosh}/bin/mosh "$@" -- tmux new-session -A -s main
        '';
      };
    })
  ];
}
