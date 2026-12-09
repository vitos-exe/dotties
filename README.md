# Dotties

My macOS and Raspberry Pi OS dotfiles, managed with [mise](https://mise.jdx.dev/).

## Setup

1. Install the prerequisites:
   - macOS: Command Line Tools (provides git): `xcode-select --install`
   - Raspberry Pi OS (Trixie, 64-bit) or other Linux: `sudo apt install -y curl git`
2. Install mise with the [install script](https://mise.run):

   ```
   curl https://mise.run | sh
   ```

3. Bootstrap this machine:

   ```
   ~/.local/bin/mise bootstrap --adopt vitos-exe/dotties --force-dotfiles -y
   ```
