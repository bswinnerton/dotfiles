# Command-line tools, the same versions on macOS and Linux.
{ lib, pkgs, ... }:
{
  home.packages =
    with pkgs;
    [
      fnm
      gh
      git
      gnupg
      gnutar
      herdr
      htop
      jq
      ripgrep
      rsync
      wget
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [ coreutils ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      # GNU coreutils with a `g` prefix, as Homebrew installs them, so `ls`
      # stays the macOS one. `timeout` has no macOS equivalent to shadow.
      coreutils-prefixed
      (writeShellScriptBin "timeout" ''exec ${coreutils}/bin/timeout "$@"'')
    ];
}
