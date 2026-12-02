# Dotties
Here you can find my dotties :)))

Managed with [mise](https://mise.jdx.dev/). This repo is the mise config directory itself, `~/.config/mise`.

- `config.toml` holds what every machine shares: dotfiles, zsh, the login shell, and the oh-my-zsh and pure repos.
- `config.macos.toml` adds the Mac-only parts: Homebrew formulae (including the CLI tools) and casks, and the AeroSpace, Ghostty and lazygit dotfiles. The AeroSpace and Search casks come from third-party taps, which mise can only read with a Ruby 3+ that it installed itself, so they may fail to install until that Ruby is in place.
- `miserc.toml` sets `auto_env = true`, which makes mise load `config.macos.toml` automatically on a Mac (and `config.linux.toml` on Linux, if one is ever added).
- `[dotfiles]` also holds line edits (`~/.zprofile/homebrew-path`, `~/.zshenv/local-bin`) that put `/opt/homebrew/bin` and `~/.local/bin` on PATH. They target `~/.zprofile` and `~/.zshenv` because edits can't be applied to a symlink such as `~/.zshrc`. `[bootstrap.mise_shell_activate]` adds the mise shims to `~/.zprofile`.
- `~/.docker/config.json` is a dotfile (it registers the brew `docker compose` and `buildx` plugins). Docker also writes `auths`/`credsStore` into it, so check `git diff` before committing.
- The dotfiles sit in `dotfiles/`, which mirrors `$HOME`: each file keeps its real name and path (`dotfiles/.zshrc`, `dotfiles/.config/nvim`, `dotfiles/Library/Application Support/...`), because `settings.dotfiles.root` points to `~/.config/mise/dotfiles`.
- mise installs the formulae and casks in `config.macos.toml` itself, next to the real Homebrew. `brew` sees the formulae, but not the casks as upgradable (`brew doctor` warns about their metadata), and mise skips a few formula post-install steps (the warnings suggest `brew postinstall <formula>`, which I have not tried).
- To pick up newly installed Homebrew formulae, run `mise bootstrap packages import --path config.macos.toml`. Casks have to be added by hand.

## Applying on a new machine

First install [Homebrew](https://brew.sh). Its installer also installs the Xcode Command Line Tools, which mise needs: it runs `/usr/bin/git` when it checks the repo, and that is only a stub until the tools are there. This can't be a bootstrap hook, because the hooks live in this repo, which isn't cloned yet.

```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then install mise (`curl https://mise.run | sh`) and run:

```
MISE_AUTO_ENV=true mise bootstrap --adopt vitos-exe/dotties
```

Keep `MISE_AUTO_ENV=true` on the first run. mise reads `miserc.toml` (which sets `auto_env`) when it starts, before `--adopt` has cloned this repo, so without the variable the first run skips `config.macos.toml`: no Homebrew packages and no Mac dotfiles. Later runs pick up `miserc.toml` from the clone and don't need it. From mise 2027.6.0 `auto_env` is on by default and the variable is no longer needed.
