# Dotties

My dotfiles for macOS, managed with [mise](https://mise.jdx.dev/). This repo is the mise config directory itself, `~/.config/mise`.

## Applying on a new machine

1. Install [Homebrew](https://brew.sh). Its installer also installs the Xcode Command Line Tools, which mise needs (it runs `/usr/bin/git`, a stub until they exist). A bootstrap hook can't do this, because the hooks live in this repo, which isn't cloned yet.

   ```
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. Install mise (`curl https://mise.run | sh`) and run:

   ```
   MISE_AUTO_ENV=true mise bootstrap --adopt vitos-exe/dotties
   ```

   Keep `MISE_AUTO_ENV=true` on the first run: mise reads `miserc.toml` before `--adopt` has cloned this repo, so without it `config.macos.toml` is skipped. It is on by default from mise 2027.6.0.

## Layout

- `config.toml`: shared by every machine. Dotfiles, zsh, login shell, oh-my-zsh and pure repos, shell activation.
- `config.macos.toml`: Mac only. Homebrew formulae and casks, the AeroSpace, Ghostty, lazygit and Docker dotfiles, and the Homebrew PATH line. `miserc.toml` (`auto_env = true`) loads it automatically on a Mac.
- `dotfiles/`: mirrors `$HOME` (`settings.dotfiles.root`).

## Notes

- PATH comes from line edits in `~/.zprofile` and `~/.zshenv`, not `~/.zshrc`: edits can't target a symlink.
- mise installs the formulae and casks itself, next to the real Homebrew. `brew` sees the formulae but can't upgrade the casks, and mise skips a few post-install steps.
- `~/.docker/config.json` is a dotfile, and Docker also writes credentials into it. Check `git diff` before committing.
- To pick up newly installed formulae: `mise bootstrap packages import --path config.macos.toml`. Casks are added by hand.
- The AeroSpace and Search casks come from third-party taps.
