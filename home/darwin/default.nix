# Files that only make sense on a Mac. On Linux this module does nothing.
{ lib, pkgs, linkFiles, ... }:
{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    home.file = lib.mkMerge [
      {
        ".hammerspoon/init.lua".source = ./hammerspoon/init.lua;
        ".gnupg/gpg-agent.conf".text = "pinentry-program ${pkgs.pinentry_mac}/bin/pinentry-mac\n";
      }
      (linkFiles "Pictures/backgrounds" ./backgrounds)
    ];

    xdg.configFile = lib.mkMerge [
      (linkFiles "ghostty" ./ghostty)
      # Import this userscript into the browser by hand.
      (linkFiles "tampermonkey" ./tampermonkey)
    ];

    # The fonts repository is private, so it cannot be a flake input without
    # giving Nix credentials. Clone it when Git can, and skip quietly until then
    # (`gh auth login && gh auth setup-git`).
    home.activation.fonts = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      fonts="$HOME/.local/share/dotfiles-fonts"
      if [ ! -d "$fonts" ]; then
        if GIT_TERMINAL_PROMPT=0 ${pkgs.git}/bin/git clone --quiet --no-checkout \
            https://github.com/bswinnerton/dotfiles-fonts.git "$fonts" 2>/dev/null; then
          ${pkgs.git}/bin/git -C "$fonts" checkout --quiet --detach 4b19680612cbee9aa26be7af2824c5285c6060a8
        else
          echo "fonts: skipped, cannot clone bswinnerton/dotfiles-fonts without GitHub credentials"
        fi
      fi
      if [ -d "$fonts" ]; then
        run mkdir -p "$HOME/Library/Fonts"
        run find "$fonts" -type f \( -name '*.otf' -o -name '*.ttf' \) -exec cp -f {} "$HOME/Library/Fonts/" \;
      fi
    '';
  };
}
