if not status is-interactive
  return
end

set -gx BAT_THEME base16
set -gx GPG_TTY (tty)

# Touch ID can't approve 1Password CLI requests when nobody is at the screen (SSH, or a remote
# Rex terminal while the screen is locked); sign in with the account password instead
if set -q SSH_CONNECTION; or begin; command -q ioreg; and ioreg -n Root -d1 2>/dev/null | string match -q '*"IOConsoleLocked" = Yes*'; end
    set -gx OP_BIOMETRIC_UNLOCK_ENABLED false
end

if test (uname) = Darwin; and type -q zed
    set -gx EDITOR zed
else
    set -gx EDITOR vim
end
