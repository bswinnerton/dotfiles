# Agent configuration (Claude Code, Codex: instructions, memory, skills, hooks,
# MCP servers) lives in a separate private repository cloned to ~/.agents.
{ config, lib, pkgs, ... }:
{
  home.packages = [ pkgs.codex ];

  # Activation runs with a bare PATH, and the installer needs git, python3,
  # the agents' own commands and Docker Desktop's docker in /usr/local/bin. It
  # runs after the home's files are linked and only warns on failure, so that
  # it cannot leave a switch half done.
  home.activation.agents = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [ -x "$HOME/.agents/install" ]; then
      run env CI=1 PATH="${lib.makeBinPath [ pkgs.git pkgs.python3 ]}:$HOME/.local/bin:${config.home.profileDirectory}/bin:$PATH:/usr/local/bin:/usr/bin:/bin" \
        "$HOME/.agents/install" </dev/null \
        || echo "agents: ~/.agents/install failed; run it by hand"
    else
      echo "~/.agents not found; skipping agent configuration"
    fi
  '';
}
