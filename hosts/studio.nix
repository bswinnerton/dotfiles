# The Mac Studio. A host file holds only what is true of one machine.
{ ... }:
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

  # Remote Login. Since macOS 26 it also unlocks FileVault after a restart:
  # `ssh brooks@studio.local` with the login password finishes the boot. Before
  # the unlock Tailscale is not up yet, so that SSH comes from the local network.
  services.openssh.enable = true;

  # Let the GPU wire up to 54GB of the 64GB of unified memory, above the ~48GB
  # macOS default, so a large-context local model stays entirely on the GPU
  # instead of spilling onto the CPU. 10GB is left for the rest of the system.
  # The limit does not persist on its own, so a daemon sets it at every boot.
  launchd.daemons.gpu-wired-limit.serviceConfig = {
    ProgramArguments = [ "/usr/sbin/sysctl" "iogpu.wired_limit_mb=55296" ];
    RunAtLoad = true;
  };

  # Rex's server's name on the tailnet.
  system.defaults.CustomUserPreferences."com.superlogical.rex"."rex.server.tailnet-hostname" = "studio-rex";

  # Leave Homebrew packages that are not declared here alone. Set this to
  # "uninstall" to have every switch remove them, once nothing on the machine
  # still depends on a Homebrew copy.
  homebrew.onActivation.cleanup = "none";
}
