if not status is-interactive
  return
end

# Export the 1Password "shell" Environment, mounted as a named pipe at ~/.config/env/shell.env.
# Mounts only work while 1Password is unlocked on this screen, so remote sessions skip this
# (37-shell-env.fish, loaded first, turns off Touch ID for them); there, run
# `op run --environment shell -- <command>` after `op signin`.
set -l op_env_file ~/.config/env/shell.env

if test "$OP_BIOMETRIC_UNLOCK_ENABLED" != false; and test -p $op_env_file; and command -q timeout
    # A locked or unapproved mount blocks the read, so give up quickly rather than stall the shell
    set -l lines (timeout 2 cat $op_env_file 2>/dev/null)
    for line in $lines
        set -l kv (string match -r '^([A-Za-z_][A-Za-z0-9_]*)=(.*)$' -- $line)
        or continue
        set -gx $kv[2] (string replace -r '^"(.*)"$|^\'(.*)\'$' '$1$2' -- $kv[3])
    end
end
