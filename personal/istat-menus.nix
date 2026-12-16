# iStat Menus. A switch writes each section below whole, so a change made in
# the app lasts until the next switch unless it is copied here. The license is
# in sections of its own, which this leaves alone. Reopen iStat Menus after a
# switch to see changes.
{
  homebrew.casks = [ "istat-menus" ];

  system.defaults.CustomUserPreferences."com.bjango.istatmenus.menubar.7" = {
    Menubar = {
      Style = 1;
      Theme.Dark = "mono";
    };
    Notifications.Enabled = 0;
    Network.Global.Bandwidth.Format = 1;
    Sensors.Global.DetailLevel = 0;
    Profiles = {
      Available.identifier = "default";
      Settings.default = {
        # Two CPU items in the menu bar; disks and sensors hidden.
        CPU.Menubar.Items = [
          { source = 1; type = 1; }
          { source = 1; type = 3; subtype = 1; }
        ];
        Disks.Menubar.Enabled = 0;
        Sensors.Menubar.Enabled = 0;
      };
    };
  };
}
