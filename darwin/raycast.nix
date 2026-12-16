# Raycast. Its first-run setup takes ⌘Space from Spotlight. Its extensions,
# aliases and snippets live in its own database: move them with its Settings >
# Advanced > Export and Import.
{
  homebrew.casks = [ "raycast" ];

  system.defaults.CustomUserPreferences."com.raycast.macos".raycastShouldFollowSystemAppearance = true;
}
