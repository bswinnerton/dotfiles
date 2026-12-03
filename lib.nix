{ lib }:
{
  # Link each file under `dir` to the same relative path under `target`.
  #
  # Linking files one at a time, instead of the directory, leaves the directory
  # writable and lets another module switch off a single file by its target
  # path, e.g. `xdg.configFile."fish/functions/worktree.fish".enable = false`.
  linkFiles = target: dir:
    lib.listToAttrs (map (file: {
      name = "${target}/${lib.removePrefix "${toString dir}/" (toString file)}";
      value.source = file;
    }) (lib.filesystem.listFilesRecursive dir));
}
