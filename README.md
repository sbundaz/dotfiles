# dotfiles

This repository contains my configuration files for bash and git, shared between macOS and Linux.

## Setup

Clone the repository anywhere and run the bootstrap script. It symlinks `.bashrc`, `.bash_aliases`, `.bash_logout` and `.gitconfig` into `~` and overwrites existing files, so back them up first if needed.

```bash
./bootstrap.sh
```

Anything that depends on the machine (identities, SSH keys) is kept out of the repository.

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
