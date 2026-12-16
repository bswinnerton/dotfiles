# Entries in com.apple.symbolichotkeys, the shortcuts in System Settings >
# Keyboard > Keyboard Shortcuts, by number. nix-darwin can only write that list
# whole, which would undo every shortcut changed by hand, so each switch adds
# just these entries. activateSettings applies them without a logout.
{ config, lib, username, ... }:
let
  cfg = config.symbolicHotKeys;
  plist = value: lib.escapeShellArg (lib.generators.toPlist { escape = true; } value);
in
{
  options.symbolicHotKeys = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule {
      options = {
        enabled = lib.mkOption { type = lib.types.bool; };
        # The character, the key code and the modifiers.
        parameters = lib.mkOption { type = lib.types.listOf lib.types.int; };
      };
    });
    default = { };
  };

  config = lib.mkIf (cfg != { }) {
    system.activationScripts.postActivation.text = lib.mkAfter ''
      (
        asUser() {
          /bin/launchctl asuser "$(/usr/bin/id -u ${username})" \
            /usr/bin/sudo -u ${username} "$@"
        }
        asUser /usr/bin/defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add \
          ${lib.concatStringsSep " " (lib.mapAttrsToList (n: v: "${n} ${plist {
            inherit (v) enabled;
            value = { type = "standard"; inherit (v) parameters; };
          }}") cfg)} &&
        asUser /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
      ) || echo >&2 "warning: could not set the keyboard shortcuts"
    '';
  };
}
