if not status is-interactive
  return
end

set -gx FZF_DEFAULT_COMMAND "rg --files --hidden --follow --no-messages --glob '!.git/*'"

# bat draws the file previews in Neovim's search.
set -gx BAT_THEME base16
