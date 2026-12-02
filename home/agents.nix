# Agent configuration (Claude Code, Codex: instructions, memory, skills, hooks,
# MCP servers) lives in a separate private repository cloned to ~/.agents.
{ lib, pkgs, isWork, ... }:
{
  config = lib.mkIf (!isWork) {
    home.packages = [ pkgs.codex ];

    home.activation.agents = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ -x "$HOME/.agents/install" ]; then
        run env CI=1 "$HOME/.agents/install" </dev/null
      else
        echo "~/.agents not found; skipping agent configuration"
      fi
    '';
  };
}
