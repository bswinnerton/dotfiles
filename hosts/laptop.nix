# The laptop.
{ ... }:
{
  imports = [ ../personal/darwin.nix ];

  # The name the entry in flake.nix is found by; also the Mac's .local name.
  networking.localHostName = "laptop";
}
