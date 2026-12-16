# The laptop.
{ ... }:
{
  imports = [ ../personal/darwin.nix ../darwin/raycast.nix ../darwin/cleanshot.nix ];

  # Rex's server's name on the tailnet.
  system.defaults.CustomUserPreferences."com.superlogical.rex"."rex.server.tailnet-hostname" = "laptop-rex";
}
