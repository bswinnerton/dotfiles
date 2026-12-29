# The personal layer: what belongs only on my own machines. Neptune tooling,
# personal accounts, and things a work computer should not have.
{ config, lib, pkgs, linkFiles, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
in
{
  imports = [ ./agents.nix ];

  home.packages = with pkgs; [
    ansible
    awscli2
    bat
    bgpq3
    btop
    curl
    dust
    fzf
    go
    grpcurl
    imagemagick
    ipcalc
    iperf3
    # One of kcat's libraries does not compile on Linux in nixpkgs 26.11 unless
    # this header is read first.
    (kcat.override {
      libserdes = libserdes.overrideAttrs { env.NIX_CFLAGS_COMPILE = "-include stdlib.h"; };
    })
    mosh
    mtr
    nmap
    # The Node for every shell and script. In interactive fish, a version picked
    # with fnm comes before it.
    nodejs
    oha
    overmind
    rustup
  ]
  # GNU coreutils at the same version as everywhere else. Only here: a Linux
  # system has its own, which can also look up accounts from a directory
  # service that Nix's copy cannot.
  ++ lib.optionals (!isDarwin) [ coreutils ]
  ++ lib.optionals isDarwin [ iproute2mac mas ];

  # fzf in Neovim: Ctrl-P to open a file, :Search to search inside files.
  programs.neovim.plugins = [ pkgs.vimPlugins.fzf-vim ];

  home.file = lib.mkMerge [
    (linkFiles "bin" ./bin)
    # Rex, the terminal, puts its `rex` command on the PATH only inside its own
    # terminals. This is the same copy, for anything started elsewhere, such as
    # an agent that needs to read a terminal. Rex puts it there the first time it
    # runs and keeps it current.
    (lib.mkIf isDarwin {
      "bin/rex".source = config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex";
    })
  ];

  xdg.configFile = lib.mkMerge [
    (linkFiles "fish" ./fish)
    (linkFiles "nvim" ./neovim)
    # Import this userscript into the browser by hand.
    (lib.mkIf isDarwin (linkFiles "tampermonkey" ./tampermonkey))
  ];
}
