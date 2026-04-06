# Dotfiles

Portable shell/editor/tmux config for macOS and Ubuntu.

## Layout

- `home/` contains files that are symlinked into `$HOME`
- `os/linux/` and `os/macos/` contain machine-specific shell overrides
- `install.sh` creates symlinks and backs up existing files

## Install

```bash
./install.sh
```

Or use the platform bootstrap:

```bash
./bootstrap.sh
```

## Notes

- Secrets are intentionally excluded from git.

## Mac Setup

1. Install prerequisites.

```bash
xcode-select --install
brew install git gh zsh tmux helix lazygit
```

2. Clone this repo and install the dotfiles.

```bash
git clone <your-dotfiles-repo> ~/code/dotfiles
cd ~/code/dotfiles
./bootstrap.sh
```

3. Add SSH config for the Ubuntu box.

Copy `home/.ssh/config.example` to `~/.ssh/config` and replace the placeholders.

```ssh-config
Host dev-web
  HostName your-ubuntu-host-or-ip
  User your-ssh-user
  LocalForward 4321 localhost:4321

Host dev
  HostName your-ubuntu-host-or-ip
  User your-ssh-user
  IdentityFile ~/.ssh/id_ed25519
```

4. Fix SSH file permissions.

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/config
```

5. Add the `devweb` helper.

```zsh
alias dev="ssh dev"

devweb() {
  local port="${1:-4321}"
  ssh -fN -L "${port}:localhost:${port}" dev || return 1
  sleep 1
  open "http://localhost:${port}"
}
```

6. Test it.

```bash
dev
devweb
```
