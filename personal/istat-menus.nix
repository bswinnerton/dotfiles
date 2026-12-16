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
      Global.ReducePadding = 1;
    };
    Notifications.Enabled = 0;
    Network = {
      Global.Bandwidth.Format = 1;
      Menubar.Mode.Bandwidth.Font = { Name = "default"; Weight = "light"; };
    };
    Sensors.Global.DetailLevel = 0;
    Profiles = {
      Available.identifier = "default";
      Settings.default = {
        CPU.Menubar.Items = [
          { source = 2; type = 4; subtype = 3; }
          { source = 1; type = 4; subtype = 3; }
        ];
        Memory.Menubar.Items = [
          { source = 3; type = 4; subtype = 3; }
        ];
        Disks.Menubar.Enabled = 0;
        Sensors.Menubar.Enabled = 0;
      };
    };
  };
}
