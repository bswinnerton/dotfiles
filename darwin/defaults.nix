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
    };

    # Preferences nix-darwin has no named option for.
    CustomUserPreferences = {
      "com.knollsoft.Rectangle".curtainChangeSize = 2; # Padded window resizing
      "zed.Zed".ApplePressAndHoldEnabled = false;
      "zed.Zed-Preview".ApplePressAndHoldEnabled = false;
    };
  };
}
