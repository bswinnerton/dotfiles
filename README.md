# Brooks' Dotfiles

Dotfiles are the preferences, tricks and hacks that you use to tame your
terminal. There are many like them, but these are mine.

![dotfiles](https://user-images.githubusercontent.com/934497/27137962-48dfe62e-50ed-11e7-990a-587e9a66851c.png)

This is a [Nix](https://nixos.org/) flake. On macOS,
[nix-darwin](https://github.com/nix-darwin/nix-darwin) manages the system and
[home-manager](https://github.com/nix-community/home-manager) manages `$HOME`;
on Linux, home-manager runs on its own. The layout grew out of
[@holman's](https://github.com/holman/dotfiles).

## Installation

Install Nix with the [official installer](https://github.com/NixOS/nix-installer),
which can also uninstall it, then clone this repository to `~/.dotfiles`.

On macOS, where `flake.nix` has an entry named after each Mac (`studio`,
`brooks-laptop`) and the switch picks the one matching the Mac's name:

```sh
sudo nix run nix-darwin/nix-darwin-26.11#darwin-rebuild -- switch --flake ~/.dotfiles
```

On Linux (`x86_64-linux` or `aarch64-linux`):

```sh
nix run home-manager/release-26.11 -- switch -b before-nix --flake ~/.dotfiles#x86_64-linux
```

A fresh Nix may need `--extra-experimental-features 'nix-command flakes'` on
that first command. A file already in the way is renamed with a `.before-nix`
suffix rather than overwritten. `~/.gitconfig` and `~/.config/fish/config.fish`
are not managed.

On macOS the first switch stops, before changing anything, at files in `/etc`
that it would replace but did not write: `/etc/nix/nix.conf` from the installer,
and `/etc/shells` if it has been edited. Rename each as the message says and run
the switch again:

```sh
sudo mv /etc/nix/nix.conf /etc/nix/nix.conf.before-nix-darwin
sudo mv /etc/shells /etc/shells.before-nix-darwin
```

On macOS the switch makes the fish that Nix installs your login shell. On Linux
nothing changes it.

### Moving a machine off the old installer

The old installer linked files and whole directories in `$HOME` into this
checkout. A switch stops at the first directory link, such as `~/.config/fish`,
so on a machine that used it, install Nix and then remove those links first:

```sh
nix --extra-experimental-features 'nix-command flakes' build --no-link \
  github:bswinnerton/dotfiles#darwinConfigurations.$(scutil --get LocalHostName).system
git -C ~/.dotfiles pull
~/.dotfiles/script/migrate --dry-run
~/.dotfiles/script/migrate
```

Then switch as above. The build takes `main` from GitHub, the same commit the
pull then brings to `~/.dotfiles`. It comes first because it is the slow part,
and from the pull until the switch finishes a new terminal starts without its
configuration. On Linux, build
`#homeConfigurations.x86_64-linux.activationPackage` instead.

On a personal Mac, stop Homebrew's PostgreSQL and Redis before the commands
above. Use the names that `brew services list` shows, for example
`brew services stop postgresql@14` and `brew services stop redis`. After the
pull, a new terminal has no `brew` on its PATH until the switch has run; call
it there by its full path, `/opt/homebrew/bin/brew` on Apple silicon. The
personal layer starts its own on the same ports, with empty data.

`script/migrate` copies what only the old `~/.gitconfig` held (name, email,
signing) to `~/.config/git/config.local`, and records each link it removes so
that `script/migrate --undo` can put them back. What the old checkout ignored
stays behind in `~/.dotfiles` and can be deleted once the new setup works:
`vim/vim.symlink` (plugins and undo history) and `git/gitconfig.symlink`.

## Day to day

| To | Do |
| --- | --- |
| Change a setting | Edit the file here, then `sudo darwin-rebuild switch --flake ~/.dotfiles` (macOS) or `home-manager switch --flake ~/.dotfiles#x86_64-linux` (Linux) |
| Apply what is on GitHub | `reload` in fish: it pulls this repository, switches, and clears the terminal |
| Add a tool, app, or plugin | Add its name to the list in the matching `.nix` file, then switch |
| Update everything | `nix flake update`, then switch. `flake.lock` pins every package, plugin, and input |
| Undo an update | `git checkout flake.lock`, then switch |

Files in `$HOME` are read-only links into `/nix/store`. An edit only takes
effect after a switch, and a program cannot write to its own managed file.

## Layout

```
flake.nix            inputs, and one entry per machine
hosts/               what is true of one machine only
darwin/              base, the Mac itself: Homebrew, macOS defaults
home/                base, everything under $HOME, one directory per topic
  packages.nix       command-line tools
  backgrounds/ fish/ ghostty/ git/ neovim/ tmux/ bin/ darwin/
personal/            layer for my own machines only
work/                layer for work machines only
script/migrate       one-time move off the old installer
```

Each topic is a `default.nix` saying where its files go, next to the files
themselves, which are ordinary fish, Vim, and tmux files. Most are linked with
`linkFiles` (`lib.nix`), one link per file.

- **fish** loads `~/.config/fish/conf.d/*.fish` in numeric order: theme and key
  bindings first, PATH before environment and prompt, local paths last.
  `conf.d/37-shell-op-env.fish` exports the 1Password "shell" Environment when
  it is mounted at `~/.config/env/shell.env`. `~/.env` is only exported after
  `set -U dotfiles_load_env 1`.
- **neovim** plugins are listed in `home/neovim/default.nix` and pinned by
  `flake.lock`; there is no plugin manager and no `:PlugInstall`. Three plugins
  that nixpkgs does not package are pinned there by commit. The spell file is
  read-only, so add words to `home/neovim/config/spell/en.utf-8.add`.
- **tmux** plugins are pinned the same way and appended to `~/.tmux.conf`.
- **macOS-only** files (Hammerspoon, the password prompt for GnuPG) live in
  `home/darwin` and do nothing on Linux.

## Packages and apps

Command-line tools come from nixpkgs (`home/packages.nix`) at the same versions
on macOS and Linux. Homebrew remains for what Nix cannot supply on a Mac
(`darwin/homebrew.nix`, and `personal/darwin.nix` and `work/darwin.nix` for the
layers): apps,
App Store apps, ruby-build, which nixpkgs lacks, and libvirt, which a Ruby gem is
built against.
nix-darwin installs Homebrew itself and runs it on every switch.

`hosts/studio.nix` sets `homebrew.onActivation.cleanup = "none"`, which leaves
undeclared Homebrew packages alone. Setting it to `"uninstall"` makes every
switch remove them. Do that only once nothing still depends on a Homebrew copy.

## Layers

`home/` and `darwin/` are the base that every machine gets. A layer is a module
a machine adds on top:

- **personal** (`personal/`): Neptune tooling (`drac-proxy`, `vnc-to-virsh`,
  `macgen`, the iDRAC userscript, Ansible, bgpq3), network tools, mosh, Go and
  Rust, fzf with its fish and Neovim setup, agent configuration, and on a Mac
  the `rex` command for the Rex terminal and the personal apps, App Store apps,
  and services in `personal/darwin.nix`.
- **work** (`work/`): the Stripe login snippet and the `obj` alias for fish,
  and on a Mac the Ghostty app (`work/darwin.nix`).

`hosts/studio.nix` and `hosts/laptop.nix` import `personal/darwin.nix`, which
also adds the home half of the layer. The Linux homes in `flake.nix` list `./personal`. A machine that
lists neither gets the base alone.

On a personal Mac, PostgreSQL and Redis are Nix services. They start at login,
accept connections from that machine only, with no password, and keep their
data under `~/.local/share`. Tailscale is the app from Homebrew, except on the
Studio, where `hosts/studio.nix` runs it as a Nix service started at boot.

A work machine is built by a separate private flake on top of this one:

```nix
{
  inputs.dotfiles.url = "github:bswinnerton/dotfiles";

  outputs = { dotfiles, ... }: {
    homeConfigurations.devbox = dotfiles.lib.mkHome {
      system = "x86_64-linux";
      modules = [ dotfiles.homeModules.work ./work.nix ];
    };
  };
}
```

`work.nix` is an ordinary home-manager module. It can add packages and files,
and switch off any file of the base by its path under `$HOME`:

```nix
{
  xdg.configFile."fish/functions/ssh.fish".enable = false;
  xdg.configFile."fish/conf.d/38-shell-secrets.fish".enable = false;
  xdg.configFile."git/config.local".source = ./gitconfig;
}
```

`~/.config/git/config` ends by including `~/.config/git/config.local`, which is
where identity and signing settings belong. `dotfiles.lib.mkDarwin` takes
`modules` (nix-darwin) and `homeModules` (home-manager) the same way; on a work
Mac, list `dotfiles.darwinModules.work` among `modules`, which also adds the
home half. Packages
cannot be removed from a list by a later module, so anything a work machine
should not get belongs in the personal layer.

## Tests

```sh
nix flake check
```

This builds the complete Linux home, including every pinned plugin. The macOS
configuration can be evaluated anywhere, but only a Mac can build or apply it:

```sh
nix eval --raw .#darwinConfigurations.studio.system.drvPath
```

## Thanks

- [@holman](https://github.com/holman/dotfiles)
- [@ryanb](https://github.com/ryanb/dotfiles)
