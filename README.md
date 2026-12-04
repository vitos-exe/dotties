# Dotties

My dotfiles for macOS, managed with [mise](https://mise.jdx.dev/). This repo is the mise config directory itself, `~/.config/mise`.

## Applying on a new machine

1. Install [Homebrew](https://brew.sh). Its installer also installs the Xcode Command Line Tools, which mise needs (it runs `/usr/bin/git`, a stub until they exist). A bootstrap hook can't do this, because the hooks live in this repo, which isn't cloned yet.

   ```
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. Install mise (`curl https://mise.run | sh`) and run:

   ```
   mise bootstrap --adopt vitos-exe/dotties
   ```

## Layout

- `config.toml`: everything. Dotfiles, Homebrew formulae, casks and taps, PATH lines, zsh login shell, oh-my-zsh and pure repos, shell activation.
- `dotfiles/`: mirrors `$HOME` (`settings.dotfiles.root`).

## Notes

- PATH comes from line edits in `~/.zprofile` and `~/.zshenv`, not `~/.zshrc`: edits can't target a symlink.
- mise installs the formulae and casks itself, next to the real Homebrew. `brew` sees the formulae but can't upgrade the casks, and mise skips a few post-install steps.
- `~/.docker/config.json` is a dotfile, and Docker also writes credentials into it. Check `git diff` before committing.
- To pick up newly installed formulae: `mise bootstrap packages import --path config.toml`. Casks are added by hand.
- The AeroSpace and Search casks come from third-party taps.
