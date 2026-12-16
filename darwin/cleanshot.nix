# CleanShot, which takes the screenshot shortcuts from macOS. Its license key
# stays out of this public repository: enter it in the app. Reopen CleanShot
# after a switch to see changes.
{ lib, username, ... }:
let
  # CleanShot stores each capture shortcut as JSON in a data value, which
  # nix-darwin cannot write. Key codes 20, 21 and 23 are 3, 4 and 5; modifiers
  # 768 are ⇧⌘.
  captureShortcuts = {
    LAVAtakeFullscreen = { carbonKey = 20; carbonModifiers = 768; };
    LAVAtakeArea = { carbonKey = 21; carbonModifiers = 768; };
    LAVAtakeAllInOne = { carbonKey = 23; carbonModifiers = 768; };
  };
  hex = s: lib.concatMapStrings
    (c: lib.fixedWidthString 2 "0" (lib.toLower (lib.toHexString (lib.strings.charToInt c))))
    (lib.stringToCharacters s);
in
{
  homebrew.casks = [ "cleanshot" ];

  # The macOS screenshot shortcuts are off, so CleanShot can have them.
  symbolicHotKeys = {
    "28" = { enabled = false; parameters = [ 51 20 1179648 ]; }; # ⇧⌘3, the screen to a file
    "29" = { enabled = false; parameters = [ 51 20 1441792 ]; }; # ⌃⇧⌘3, the screen to the clipboard
    "30" = { enabled = false; parameters = [ 52 21 1179648 ]; }; # ⇧⌘4, an area to a file
    "31" = { enabled = false; parameters = [ 52 21 1441792 ]; }; # ⌃⇧⌘4, an area to the clipboard
    "184" = { enabled = false; parameters = [ 53 23 1179648 ]; }; # ⇧⌘5, the screenshot toolbar
  };

  system.defaults.CustomUserPreferences."pl.maketheweb.cleanshotx" = {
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

  system.activationScripts.postActivation.text = lib.mkAfter ''
    (
      asUser() {
        /bin/launchctl asuser "$(/usr/bin/id -u ${username})" \
          /usr/bin/sudo -u ${username} "$@"
      }
      ${lib.concatStringsSep " &&\n  " (lib.mapAttrsToList (n: v:
        "asUser /usr/bin/defaults write pl.maketheweb.cleanshotx ${n} -data ${hex (builtins.toJSON v)}")
        captureShortcuts)}
    ) || echo >&2 "warning: could not set CleanShot's capture shortcuts"
  '';
}
