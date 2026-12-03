# The Mac Studio. A host file holds only what is true of one machine.
{ ... }:
{
  imports = [ ../personal/darwin.nix ];

  # Tailscale runs as a service here, not as the app, so that it is up before
  # anyone logs in. It keeps its sign-in in /Library/Tailscale.
  services.tailscale.enable = true;

  # Leave Homebrew packages that are not declared here alone. Set this to
  # "uninstall" to have every switch remove them, once nothing on the machine
  # still depends on a Homebrew copy.
  homebrew.onActivation.cleanup = "none";
}
