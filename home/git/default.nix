{
  # Git reads ~/.config/git/config before ~/.gitconfig. Managing the former
  # leaves ~/.gitconfig an ordinary writable file for `git config --global`
  # and tools such as `gh auth setup-git`.
  xdg.configFile."git/config".source = ./config;
  xdg.configFile."git/ignore".source = ./ignore;
}
