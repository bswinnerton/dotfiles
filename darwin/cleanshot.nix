# CleanShot. Its first-run setup takes the screenshot shortcuts from macOS.
# Its license key stays out of this public repository: enter it in the app.
{
  homebrew.casks = [ "cleanshot" ];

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
}
