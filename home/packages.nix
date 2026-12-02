# Command-line tools, the same versions on macOS and Linux.
{ lib, pkgs, isWork, ... }:
{
  home.packages =
    with pkgs;
    [
      ansible
      bat
      bgpq3
      fnm
      fzf
      gist
      git
      gnupg
      gnutar
      go
      grpcurl
      htop
      ipcalc
      iperf3
      jq
      mosh
      mtr
      nmap
      ripgrep
      rsync
      rustup
      universal-ctags
      wget
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [ coreutils ]
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      # GNU coreutils with a `g` prefix, as Homebrew installs them, so `ls`
      # stays the macOS one. `timeout` has no macOS equivalent to shadow.
      coreutils-prefixed
      (writeShellScriptBin "timeout" ''exec ${coreutils}/bin/timeout "$@"'')
      iproute2mac
      reattach-to-user-namespace
    ]
    ++ lib.optionals (!isWork) [
      gh
      imagemagick
    ];
}
