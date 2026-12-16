# The Mac Studio. A host file holds only what is true of one machine.
{ username, ... }:
{
  imports = [ ../personal/darwin.nix ];

  # Tailscale runs as a service here, not as the app, so that it is up before
  # anyone logs in. It keeps its sign-in in /Library/Tailscale.
  services.tailscale.enable = true;

  # Always on: never sleep, come back after a power cut, wake for the network.
  # FileVault still holds a restart at its unlock screen until someone logs in.
  power.sleep.computer = "never";
  power.restartAfterPowerFailure = true;
  networking.wakeOnLan.enable = true;

  # The Claude app serves Remote Control for the folders it lists, so it opens
  # at login. It is the only Remote Control server here: no `claude
  # remote-control` agent alongside it.
  home-manager.users.${username}.launchd.agents.claude-desktop = {
    enable = true;
    config = {
      Label = "com.brooks.claude-desktop";
      ProgramArguments = [ "/usr/bin/open" "-g" "-a" "/Applications/Claude.app" ];
      RunAtLoad = true;
    };
  };

  # Leave Homebrew packages that are not declared here alone. Set this to
  # "uninstall" to have every switch remove them, once nothing on the machine
  # still depends on a Homebrew copy.
  homebrew.onActivation.cleanup = "none";
}
