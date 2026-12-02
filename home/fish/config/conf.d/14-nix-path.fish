# Put Nix-installed programs on PATH, ahead of Homebrew's, in any fish: the one
# Nix installs, or a login shell that still points at Homebrew's or a distro's.
# Once a directory is on the list this does nothing, so startup stays cheap.
for dir in /nix/var/nix/profiles/default/bin /run/current-system/sw/bin /etc/profiles/per-user/$USER/bin $HOME/.nix-profile/bin
  if test -d $dir
    fish_add_path $dir
  end
end
