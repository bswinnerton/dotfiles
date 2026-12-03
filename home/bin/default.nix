# Scripts for ~/bin, which fish puts on PATH.
{ linkFiles, ... }:
{
  home.file = linkFiles "bin" ./scripts;
}
