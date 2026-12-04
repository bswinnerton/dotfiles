# The Mac Studio. A host file holds only what is true of one machine.
{ lib, pkgs, ... }:
{
  imports = [ ../personal/darwin.nix ];

  # Tailscale runs twice here, because no single kind of Tailscale on a Mac can
  # do both jobs. The app (from ../personal/darwin.nix) sends this Mac's traffic
  # through an exit node. This service is what other machines reach with
  # `tailscale ssh`, and it is up before anyone logs in. It runs with
  # userspace networking, so it adds no network interface and no routes and
  # leaves those to the app. It keeps its sign-in in /Library/Tailscale.
  #
  # While the app is open, `tailscale` talks to the app. To talk to this
  # service, name its socket:
  #   tailscale --socket=/var/run/tailscaled.socket status
  environment.systemPackages = [ pkgs.tailscale ];
  launchd.daemons.tailscaled = {
    command = "${lib.getExe' pkgs.tailscale "tailscaled"} --tun=userspace-networking";
    serviceConfig = {
      Label = "com.tailscale.tailscaled";
      RunAtLoad = true;
    };
  };

  # Leave Homebrew packages that are not declared here alone. Set this to
  # "uninstall" to have every switch remove them, once nothing on the machine
  # still depends on a Homebrew copy.
  homebrew.onActivation.cleanup = "none";
}
