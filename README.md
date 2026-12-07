# Dotties

My macOS and Raspberry Pi OS dotfiles, managed with [mise](https://mise.jdx.dev/).

## Setup

1. Install the prerequisites (git):
   - macOS: `xcode-select --install`
   - Raspberry Pi OS (Trixie, 64-bit): `sudo apt install -y curl git`
2. Install mise and bootstrap:

   ```
   curl https://mise.run | sh
   ~/.local/bin/mise bootstrap --adopt vitos-exe/dotties --force-dotfiles -y
   ```
