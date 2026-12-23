# Installation

* Install [GNU stow](https://www.gnu.org/software/stow/)
* `make`

## Neovim

Requires Neovim 0.12+. Plugins are managed with the built-in `vim.pack` and
install on first launch.

Required tools:

* `git`, `make`, a C compiler (telescope-fzf-native)
* `curl`, `gzip`, `tar`, `unzip` (Mason server installs)
* `rg` and `fd` (telescope)
* A [Nerd Font](https://www.nerdfonts.com/) (neo-tree and lualine icons)
* `jq` (`:FormatJSON`)

Optional:

* `tree-sitter` CLI (installs treesitter parsers)
* LSP servers are managed by Mason: LuaLS, Bash, Ruff, and basedpyright are
  installed automatically; other Mason-supported servers can be installed from
  `:Mason` and are enabled automatically.
* `shellcheck`, `shfmt`

## Vim

Plugins are managed with vim-plug, which bootstraps itself on first launch.
Requires `curl`, `fzf` and `rg`.
