# Raycast, which takes ⌘Space from Spotlight. Its extensions, aliases and
# snippets live in its own database: move them with its Settings > Advanced >
# Export and Import. Reopen Raycast after a switch to see changes.
{
  homebrew.casks = [ "raycast" ];

  symbolicHotKeys."64" = { enabled = true; parameters = [ 32 49 524288 ]; }; # Spotlight on ⌥Space

  system.defaults.CustomUserPreferences."com.raycast.macos" = {
    raycastGlobalHotkey = "Command-49"; # ⌘Space
    raycastShouldFollowSystemAppearance = true;
  };
}
