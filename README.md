# Vim Configuration

Modernised Vim 9.1 configuration with native Vim packages and no plugin
manager.

## Features

- Nord colour scheme with true colour (`termguicolors`), matched to the Sway/Waybar palette
- `vim-airline` statusline and buffer tabline (ASCII symbols, no patched font needed)
- `ALE` async linting (configured to use `flake8` for Python)
- `vim-commentary` (`gcc`) and `vim-surround` (`cs`, `ds`, `ys`)
- `undotree` (`<F5>`)
- Persistent undo, swap and backup files under `~/.local/state/vim/`
- EditorConfig support via Vim's built-in `editorconfig` package
- XDG clipboard via Vim's built-in OSC 52 provider (works in `foot`/Sway)

## Requirements

- Vim 9.1 or newer (for `~/.config/vim/vimrc` support)
- `git`
- Optional: `flake8` for Python linting in ALE

## Install

Clone the repo:

```sh
git clone https://github.com/jonsowman/dotvim.git ~/code/dotvim
```

Link the vimrc into Vim's XDG config directory:

```sh
mkdir -p ~/.config/vim
ln -sf ~/code/dotvim/vimrc ~/.config/vim/vimrc
```

> Make sure `~/.vimrc` and `~/.vim/vimrc` do not exist; Vim prioritises those
> over `~/.config/vim/vimrc`.

Install the plugins as native Vim packages:

```sh
mkdir -p ~/.config/vim/pack/plugins/start
cd ~/.config/vim/pack/plugins/start

git clone https://github.com/nordtheme/vim.git nord
git clone https://github.com/vim-airline/vim-airline.git
git clone https://github.com/vim-airline/vim-airline-themes.git
git clone https://github.com/dense-analysis/ale.git
git clone https://github.com/tpope/vim-commentary.git
git clone https://github.com/tpope/vim-surround.git
git clone https://github.com/mbbill/undotree.git
```

The `editorconfig` and `osc52` packages ship with Vim 9.1 and are loaded by the
vimrc directly. State directories under `~/.local/state/vim/` are created
automatically on first start.

## Key mappings

- `<leader>` is `,`
- `,<space>` — clear search highlighting
- `,v` — select line to the end of recently changed/yanked text
- `,d` — delete into the black-hole register
- `'` / `` ` `` — swapped linewise/exact mark motions
- `<F5>` — toggle Undotree

## Credit

Thanks to @adamgreig for the starting config!
