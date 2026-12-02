if not status is-interactive
  return
end

# Export the 1Password "shell" Environment, mounted as a named pipe at ~/.config/env/shell.env.
# Mounts only work while 1Password is unlocked on this screen, so SSH sessions skip this;
# there, run `op run --environment shell -- <command>` after `op signin`.
set -l op_env_file ~/.config/env/shell.env

if not set -q SSH_CONNECTION; and test -p $op_env_file; and command -q timeout
    for line in (timeout 30 cat $op_env_file 2>/dev/null)
        set -l kv (string match -r '^([A-Za-z_][A-Za-z0-9_]*)=(.*)$' -- $line)
        or continue
        set -gx $kv[2] (string replace -r '^"(.*)"$|^\'(.*)\'$' '$1$2' -- $kv[3])
    end
end
