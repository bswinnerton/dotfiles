# Raycast, which takes ⌘Space from Spotlight, and CleanShot, which takes the
# screenshot shortcuts from macOS. Reopen both apps after a switch to see changes.
{ lib, username, ... }:
let
  # Entries in com.apple.symbolichotkeys, the shortcuts in System Settings >
  # Keyboard > Keyboard Shortcuts, by number. Parameters are the character,
  # the key code and the modifiers.
  shortcut = enabled: parameters: {
    inherit enabled;
    value = { type = "standard"; inherit parameters; };
  };
  symbolicHotKeys = {
    "64" = shortcut true [ 32 49 524288 ]; # Spotlight on ⌥Space
    "28" = shortcut false [ 51 20 1179648 ]; # ⇧⌘3, the screen to a file
    "29" = shortcut false [ 51 20 1441792 ]; # ⌃⇧⌘3, the screen to the clipboard
    "30" = shortcut false [ 52 21 1179648 ]; # ⇧⌘4, an area to a file
    "31" = shortcut false [ 52 21 1441792 ]; # ⌃⇧⌘4, an area to the clipboard
    "184" = shortcut false [ 53 23 1179648 ]; # ⇧⌘5, the screenshot toolbar
  };

  # CleanShot stores each capture shortcut as JSON in a data value. Key codes
  # 20, 21 and 23 are 3, 4 and 5; modifiers 768 are ⇧⌘.
  cleanShotShortcuts = {
    LAVAtakeFullscreen = { carbonKey = 20; carbonModifiers = 768; };
    LAVAtakeArea = { carbonKey = 21; carbonModifiers = 768; };
    LAVAtakeAllInOne = { carbonKey = 23; carbonModifiers = 768; };
  };

  hex = s: lib.concatMapStrings
    (c: lib.fixedWidthString 2 "0" (lib.toLower (lib.toHexString (lib.strings.charToInt c))))
    (lib.stringToCharacters s);
  plist = value: lib.escapeShellArg (lib.generators.toPlist { escape = true; } value);
in
{
  homebrew.casks = [ "cleanshot" "raycast" ];

  system.defaults.CustomUserPreferences = {
    "com.raycast.macos" = {
      raycastGlobalHotkey = "Command-49"; # ⌘Space
      raycastShouldFollowSystemAppearance = true;
    };

    # The license key stays out of this public repository: enter it in the app.
    "pl.maketheweb.cleanshotx" = {
      showMenubarIcon = false;
      captureWithoutDesktopIcons = true;
      transparentWindowBackground = true;
      popupSize = 2;
      popupAskForDestinationWhenSaving = false;
      deletePopupAfterDragging = true;
      confirmVideoDelete = false;
      doNotDisturbWhileRecording = true;
      highlightClicks = true;
      showKeystrokes = false;
      ocrDetectURLs = false;
      analyticsAllowed = false;
      SUAutomaticallyUpdate = false;
      SUEnableAutomaticChecks = false;
    };
  };

  # nix-darwin can write neither a single entry inside the shortcuts list,
  # which would replace the whole list and every shortcut changed by hand, nor
  # a data value. activateSettings applies the shortcuts without a logout.
  system.activationScripts.postActivation.text = lib.mkAfter ''
    (
      asUser() {
        /bin/launchctl asuser "$(/usr/bin/id -u ${username})" \
          /usr/bin/sudo -u ${username} "$@"
      }
      asUser /usr/bin/defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add \
        ${lib.concatStringsSep " " (lib.mapAttrsToList (n: v: "${n} ${plist v}") symbolicHotKeys)} &&
      ${lib.concatStrings (lib.mapAttrsToList (n: v:
        "asUser /usr/bin/defaults write pl.maketheweb.cleanshotx ${n} -data ${hex (builtins.toJSON v)} &&\n  ")
        cleanShotShortcuts)}asUser /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
    ) || echo >&2 "warning: could not set the Raycast and CleanShot shortcuts"
  '';
}
