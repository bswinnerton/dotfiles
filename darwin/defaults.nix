# Inspired by: http://mths.be/osx
{
  system.defaults = {
    NSGlobalDomain = {
      NSTableViewDefaultSizeMode = 1; # Small sidebar icons
      AppleKeyboardUIMode = 3; # Full keyboard access, e.g. Tab in modal dialogs
      InitialKeyRepeat = 12; # An insanely fast keyboard repeat rate
      KeyRepeat = 1;
    };

    trackpad.Clicking = true; # Tap to click, on a built-in or a Bluetooth trackpad

    finder = {
      FXPreferredViewStyle = "Nlsv"; # List view in all Finder windows
      ShowExternalHardDrivesOnDesktop = true;
      ShowMountedServersOnDesktop = true;
      ShowRemovableMediaOnDesktop = true;
      NewWindowTarget = "Home"; # New windows open to ~, not Recents
    };

    dock.autohide = true;

    # Preferences nix-darwin has no named option for.
    CustomUserPreferences = {
      "com.knollsoft.Rectangle" = {
        curtainChangeSize = 2; # Padded window resizing
        alternateDefaultShortcuts = true;
        hideMenubarIcon = true;
        gapSize = 10.0;
        subsequentExecutionMode = 1; # Repeating a half moves the window to the next display
        windowSnapping = 2; # Dragging a window to a screen edge does not snap it
        launchOnLogin = true; # Rectangle adds itself to login items when it starts
      };
      "zed.Zed".ApplePressAndHoldEnabled = false;
      "zed.Zed-Preview".ApplePressAndHoldEnabled = false;
    };
  };
}
