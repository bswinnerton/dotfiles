{ pkgs, linkFiles, ... }:
let
  # Plugins nixpkgs does not package: pinned here by commit and content hash.
  fromGitHub = owner: repo: rev: hash:
    pkgs.vimUtils.buildVimPlugin {
      pname = repo;
      version = builtins.substring 0 7 rev;
      src = pkgs.fetchFromGitHub { inherit owner repo rev hash; };
    };
in
{
  programs.neovim = {
    enable = true;
    vimAlias = true;
    withNodeJs = true; # coc.nvim runs on Node

    # Every plugin is pinned by flake.lock; there is no :PlugInstall.
    plugins = with pkgs.vimPlugins; [
      # Addons
      lightline-vim
      nerdtree
      vim-gitgutter
      vim-multiple-cursors
      vim-surround
      vim-rooter
      fzf-vim

      # Tmux integration
      vimux
      vim-tmux-navigator

      # File system navigation
      vim-eunuch

      # Syntax highlighting. Neovim already ships Markdown, Haml, and Less.
      vim-ruby
      vim-endwise
      vim-rails
      vim-json
      vim-coffee-script
      vim-javascript
      vim-jsx-pretty
      vim-prettier
      vim-graphql
      vim-go
      vim-fish
      vim-toml
      rust-vim
      (fromGitHub "vim-scripts" "bird-syntax" "8d9d7b13425aa1290dce9bcb0330eb155fbc1756" "sha256-55uMueKZT4A1Cp52zuICM8E+hbEusIG33qz79MHxF0M=")
      (fromGitHub "Glench" "Vim-Jinja2-Syntax" "2c17843b074b06a835f88587e1023ceff7e2c7d1" "sha256-57kZn10XBpCRRXsFSSEIUngdIJSj3cmNQHnkObj+ro4=")

      # Syntax errors
      ale
      vim-better-whitespace

      # Markdown support
      goyo-vim

      # Git support
      vim-rhubarb
      vim-fugitive

      # ctags
      vim-gutentags

      # Themes
      base16-vim
      tokyonight-nvim
      (fromGitHub "bswinnerton" "vim-base16-lightline" "c3913317a6a6953ef6411cc87d37afb0d4993e70" "sha256-LRdX8FYkYCSP7znf27Mtb8oi7hVczb+2ZQWFXrwmWe4=")

      # Testing
      vim-test
      (fromGitHub "bswinnerton" "vim-test-github" "a87975b2c938445221bd9eda59e4d44526cd9e63" "sha256-Rv3D1PEfcT6Pl+GLrKd6UDwhPPC8olqQOqiPdNnnXew=")

      # Display hex colors
      (fromGitHub "chrisbra" "Colorizer" "f5d69c0dea9f36e2eb025c7d86cc62b5a0d8af62" "sha256-2dBFBr8enmMv681gpL8HJtl57kk7v6W9QXfw36teWDY=")

      # Gist
      webapi-vim
      vim-gist

      # Completion, and the coc extensions nixpkgs packages
      coc-nvim
      coc-css
      coc-git
      coc-html
      coc-json
      coc-markdownlint
      coc-pyright
      coc-rust-analyzer
      coc-sh
      coc-solargraph
    ];

    extraConfig = builtins.readFile ./init.vim;
  };

  # plugin/, after/, and spell/, linked into ~/.config/nvim file by file.
  xdg.configFile = linkFiles "nvim" ./config;
}
