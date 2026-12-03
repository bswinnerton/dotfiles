# Inspired by: http://mths.be/osx
{
  system.defaults = {
    NSGlobalDomain = {
      NSTableViewDefaultSizeMode = 1; # Small sidebar icons
      AppleKeyboardUIMode = 3; # Full keyboard access, e.g. Tab in modal dialogs
      InitialKeyRepeat = 12; # An insanely fast keyboard repeat rate
      KeyRepeat = 1;
    };

    # Tap to click, on a laptop's own trackpad and on a Bluetooth one.
    trackpad.Clicking = true;
    CustomUserPreferences."com.apple.driver.AppleBluetoothMultitouch.trackpad".Clicking = true;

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
