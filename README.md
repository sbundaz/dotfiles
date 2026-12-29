# dotfiles

This repository contains my configuration files for bash, git, Neovim (LazyVim) and Ghostty, shared between macOS and Linux.

## Setup

Clone the repository anywhere and run the bootstrap script. It symlinks `.bashrc`, `.bash_aliases`, `.bash_logout`, `.gitconfig`, `~/.config/nvim`, `~/.config/ghostty/config` and `~/.cman` into place. Files or folders already there are moved to `~/.dotfiles-backup-<timestamp>/` first, and running the script again is safe.

```bash
./bootstrap.sh
```

Because the targets are symlinks, editing a file in the repository or in `~` is the same thing: commit and push from the repository to sync. Anything that depends on the machine (identities, SSH keys) is kept out of the repository.

## Custom manual

`cman --bash` opens the bash shortcuts cheat sheet in `less` from any directory, and `cman --nvim` the Neovim (LazyVim) one. To add a page, create `docs/cman/<topic>.md` (available as `~/.cman/<topic>.md`) and open it with `cman --<topic>`.

## Neovim

The configuration in `nvim/` is LazyVim. Neovim and `git` must be installed; plugins are installed on first launch. `lazy-lock.json` and `lazyvim.json` are rewritten by plugin updates and `:LazyExtras`, so commit them when they change to keep machines in sync.

## Ghostty

`ghostty/config` holds the appearance settings and keybindings. `super` is Command on macOS. Option+Command+Left/Right switches tabs, and Ctrl+Option+Left/Right moves between side-by-side splits. Reload it with Command+Shift+, on macOS.

## Personal laptop (Linux)

Nothing else to configure: every repository uses the personal email from `.gitconfig`, and `github.com` uses the personal SSH key.

## Work laptop (macOS)

Repositories under `~/work` use the work email, everything else uses the personal one.

1. Create `~/.gitconfig-work`, which `.gitconfig` includes only for repositories under `~/work`:

   ```ini
   [user]
       email = <work email>

   [core]
       sshCommand = ssh -i ~/.ssh/id_ed25519

   [gpg]
       format = ssh

   [user]
       signingkey = ~/.ssh/id_ed25519.pub

   [commit]
       gpgsign = true
   ```

2. Add both SSH keys to `~/.ssh/config`. `github.com` is the work account, `github.personal.com` is an alias for the personal account:

   ```
   Host github.com
       AddKeysToAgent yes
       UseKeychain yes
       HostName github.com
       User git
       IdentityFile ~/.ssh/id_ed25519

   Host github.personal.com
       HostName github.com
       User git
       IdentityFile ~/.ssh/id_ed25519_personal
       IdentitiesOnly yes
   ```

3. Clone personal repositories (including this one) with the `github.personal.com` host so the personal key is used, and place them under `~/personal`:

   ```bash
   git clone git@github.personal.com:<user>/<repo>.git ~/personal/<repo>
   ```

   For an existing clone, switch the remote with `git remote set-url origin git@github.personal.com:<user>/<repo>.git`.
