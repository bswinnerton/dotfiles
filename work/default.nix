# The work layer kept in this repository: the Stripe login snippet. The rest of
# a work machine's setup lives in a private flake that builds on this one.
{ linkFiles, ... }:
{
  xdg.configFile = linkFiles "fish" ./fish;
}
