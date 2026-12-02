if not status is-interactive
  return
end

set -gx BAT_THEME base16
set -gx GPG_TTY (tty)

# Touch ID can't approve 1Password CLI requests over SSH; sign in with the account password instead
if set -q SSH_CONNECTION
    set -gx OP_BIOMETRIC_UNLOCK_ENABLED false
end

if test (uname) = Darwin; and type -q zed
    set -gx EDITOR zed
else
    set -gx EDITOR vim
end
