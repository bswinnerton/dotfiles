# After every fish_add_path, which would otherwise put Nix's Node ahead of the
# version fnm selects.
if test -d $HOME/.local/share/fnm
  fish_add_path $HOME/.local/share/fnm
end
if status is-interactive; and type -q fnm
  fnm env --shell fish | source
end
