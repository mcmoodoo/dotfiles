# Dotfiles — CachyOS

Core development configuration for CachyOS, based on the `popos-cosmic` branch.

Only five GNU Stow packages are deployed:

| Package | Purpose |
| --- | --- |
| bash | Interactive shell, vi editing and optional CLI integrations |
| nvim | Existing Neovim workflow and locked plugins |
| starship | Shell prompt |
| ghostty | Default terminal appearance with 91% background opacity |
| gh | GitHub CLI preferences |

The other packages remain in the repository for reference and are not deployed.

## Setup

Install the required applications separately: Bash, GNU Stow, Git, Neovim (0.11+),
Starship, Ghostty, GitHub CLI and JetBrainsMono Nerd Font.
Neovim's tooling also needs a compiler, Make, ripgrep, Node.js/npm, Python and uv.
FZF, eza, zoxide, Zellij, Yazi and Lazygit are optional shell integrations.

From the repository root, preview links before applying:

```sh
stow --target="$HOME" --no-folding --simulate --verbose bash nvim starship ghostty gh
stow --target="$HOME" --no-folding bash nvim starship ghostty gh
```

Resolve existing-file conflicts explicitly; do not overwrite existing configuration.
GitHub authentication remains local. Restart Bash and Ghostty after linking.
In Neovim, use `:Lazy restore` to restore pinned plugin versions and
`:MasonToolsInstallSync` to install editor tools. Validate Ghostty with
`ghostty +validate-config`.

No desktop, bootloader, system service or hardware settings are managed by this branch.
