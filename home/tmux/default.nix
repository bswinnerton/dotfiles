{ lib, pkgs, linkFiles, ... }:
let
  smooth-scroll = pkgs.tmuxPlugins.mkTmuxPlugin {
    pluginName = "smooth-scroll";
    version = "2d686bc";
    rtpFilePath = "smooth-scroll.tmux";
    src = pkgs.fetchFromGitHub {
      owner = "azorng";
      repo = "tmux-smooth-scroll";
      rev = "2d686bc5b696c0e66173997e5141b14c8bedd973";
      hash = "sha256-+DtK0hMO1TAPYR/0jF12I5mqGOAz8PiMzhvGQDbwm3k=";
    };
  };

  plugins = with pkgs.tmuxPlugins; [ resurrect yank logging smooth-scroll ];
in
{
  home.packages = [ pkgs.tmux ];

  # tmux.conf stays a plain file. The plugins TPM used to clone are appended
  # to it as pinned paths, so there is nothing to install from inside tmux.
  home.file = lib.mkMerge [
    { ".tmux.conf".text = builtins.readFile ./tmux.conf + lib.concatMapStrings (p: "run-shell ${p.rtp}\n") plugins; }
    (linkFiles ".tmuxinator" ./tmuxinator)
  ];
}
