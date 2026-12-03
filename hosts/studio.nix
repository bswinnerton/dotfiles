# The Mac Studio. A host file holds only what is true of one machine.
{ ... }:
{
  imports = [ ../personal/darwin.nix ];

  # Leave Homebrew packages that are not declared here alone. Set this to
  # "uninstall" to have every switch remove them, once nothing on the machine
  # (the login shell in particular) still depends on a Homebrew copy.
  homebrew.onActivation.cleanup = "none";
}
