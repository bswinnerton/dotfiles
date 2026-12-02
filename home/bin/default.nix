# Scripts for ~/bin, which fish puts on PATH.
{ lib, pkgs, linkFiles, ... }:
{
  home.file = lib.mkMerge [
    (linkFiles "bin" ./scripts)
    (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (linkFiles "bin" ./darwin))
  ];
}
