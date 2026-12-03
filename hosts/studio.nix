# The Mac Studio. A host file holds only what is true of one machine.
{ config, ... }:
{
  imports = [ ../personal/darwin.nix ];

  # The login shell here is still Homebrew's fish, so keep it in /etc/shells
  # until `chsh` moves to the one Nix installs.
  environment.shells = [ "${config.homebrew.prefix}/bin/fish" ];

  # Leave Homebrew packages that are not declared here alone. Set this to
  # "uninstall" to have every switch remove them, once nothing on the machine
  # (the login shell in particular) still depends on a Homebrew copy.
  homebrew.onActivation.cleanup = "none";
}
