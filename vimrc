" ~/.config/vim/vimrc
" Modernised Vim configuration for Vim 9.1
" Based on jonsowman/dotvim (2015)

" --- Filetype / syntax ------------------------------------------------
filetype plugin indent on
syntax enable

" --- Behaviour --------------------------------------------------------
set backspace=indent,eol,start
set hidden
set mouse=a
set splitright
set splitbelow
set scrolloff=8
set sidescrolloff=8
set updatetime=250
set signcolumn=yes
set belloff=all
set modelines=0
set nofoldenable
set title

" --- Appearance -------------------------------------------------------
set background=dark
if has('termguicolors')
    set termguicolors
endif
set number
set ruler
set showcmd
set noshowmode
set colorcolumn=+1
set textwidth=79
colorscheme nord

" --- Indentation ------------------------------------------------------
set tabstop=4
set shiftwidth=4
set softtabstop=-1
set expandtab
set smarttab
set autoindent
set shiftround

" --- Search -----------------------------------------------------------
set ignorecase
set smartcase
set incsearch
set hlsearch

" --- Files, swap, undo ------------------------------------------------
let s:state_home = empty($XDG_STATE_HOME) ? expand('~/.local/state') : $XDG_STATE_HOME
let s:vim_state = s:state_home . '/vim'
for s:dir in ['undo', 'swap', 'backup']
    call mkdir(s:vim_state . '/' . s:dir, 'p')
endfor
let &undodir = s:vim_state . '/undo//'
let &directory = s:vim_state . '/swap//'
let &backupdir = s:vim_state . '/backup//'
set undofile
set nobackup
set nowritebackup

" --- Wildmenu / completion --------------------------------------------
set wildmenu
set wildmode=longest:full,full
set wildoptions=pum
set wildignore=*.pyc,__pycache__,*.o,*.a,*.so,*.swp,*.swo,.git/**
set completeopt=menuone,noinsert,noselect
set shortmess+=c
set pumheight=10

" --- Shell ------------------------------------------------------------
if &shell =~# 'fish$'
    set shell=/bin/sh
endif

" --- Clipboard (Sway / foot via OSC 52) -------------------------------
" The Ubuntu Vim build lacks +clipboard, but has clipboard providers.
" foot advertises OSC 52 support in its DA1 response, so Vim's built-in
" osc52 provider gives us + and * registers backed by the Sway clipboard.
if has('clipboard_provider')
    silent! packadd osc52
    set clipmethod+=osc52
    set clipboard=unnamedplus
endif

" --- Plugin configuration ---------------------------------------------
" Native packages live in ~/.config/vim/pack/plugins/start:
" nord, vim-airline (+ themes), ale, vim-commentary, vim-surround,
" undotree. No plugin manager needed.

" vim-airline (replaces Powerline). The nord plugin ships its own matching
" airline theme at autoload/airline/themes/nord.vim.
let g:airline_powerline_fonts = 0
let g:airline_symbols_ascii = 1
let g:airline_theme = 'nord'
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#ale#enabled = 1
set laststatus=2

" ALE (replaces Syntastic)
let g:ale_sign_error = '✗'
let g:ale_sign_warning = '⚠'
let g:ale_echo_msg_error_str = 'E'
let g:ale_echo_msg_warning_str = 'W'
let g:ale_echo_msg_format = '[%linter%] %s [%severity%]'
let g:ale_linters = {'python': ['flake8']}
let g:ale_fix_on_save = 0

" --- Key mappings -----------------------------------------------------
let mapleader = ','

" Clear search highlighting
nnoremap <silent> <leader><space> :nohlsearch<CR>

" Highlight to end of recently changed/yanked text
nnoremap <leader>v V`]

" Delete into the black hole register
nnoremap <leader>d "_d
xnoremap <leader>d "_d

" Swap linewise/exact mark motions
nnoremap ' `
nnoremap ` '

" Undotree (replaces GundoToggle)
nnoremap <silent> <F5> :UndotreeToggle<CR>

" --- Timeouts ---------------------------------------------------------
set timeout
set timeoutlen=300
set ttimeoutlen=10

" --- Filetype tweaks --------------------------------------------------
augroup vimrc_filetypes
    autocmd!
    autocmd FileType html setlocal shiftwidth=2 softtabstop=2 expandtab
    autocmd FileType json setlocal textwidth=0 formatoptions-=t
    autocmd BufNewFile,BufRead *.sls setfiletype yaml
augroup END

" Built-in Vim 9.1 EditorConfig support (loaded last so it can override
" the fallback indentation rules above).
silent! packadd editorconfig
