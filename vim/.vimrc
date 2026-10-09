set nocompatible

let mapleader = "\<Space>"

" Keep backup, swap and undo files out of the working tree
for s:dir in ['backup', 'swap', 'undo']
  call mkdir($HOME . '/.vim/' . s:dir, 'p', 0700)
endfor
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set undodir=~/.vim/undo//
set undofile

set encoding=utf-8
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
set exrc
set secure
set number
set mouse=a
set scrolloff=5
set fileformats=unix,dos,mac
set colorcolumn=80
set cursorline
set ignorecase smartcase
set splitright splitbelow
set signcolumn=yes
set updatetime=250
set timeoutlen=500
set clipboard=unnamedplus
set list listchars=tab:»\ ,trail:·,nbsp:␣
set noshowmode
filetype plugin indent on

" Load vim-plug if not installed
if executable("curl") && empty(glob("~/.vim/autoload/plug.vim"))
  execute '!curl --create-dirs -fLo ~/.vim/autoload/plug.vim https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')

Plug 'tpope/vim-sensible'
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-commentary'
Plug 'sheerun/vim-polyglot'
Plug 'joshdick/onedark.vim'
Plug 'vim-airline/vim-airline'
Plug 'preservim/nerdtree'
Plug 'christoomey/vim-tmux-navigator'
Plug 'ntpeters/vim-better-whitespace'
Plug 'mbbill/undotree'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'FredDeschenes/httplog'

call plug#end()

" vim-airline
let g:airline_theme = 'onedark'
let g:airline_powerline_fonts = 1

" NERDTree
augroup user_nerdtree
  autocmd!
  autocmd BufEnter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | quit | endif
augroup END
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <Leader>m :NERDTreeFind<CR>

" Colors
syntax enable
set background=dark
if has("termguicolors")
  set termguicolors
endif
let g:onedark_color_overrides = {
\ "black": {"gui": "#2F343F", "cterm": "235", "cterm16": "0" },
\}
colorscheme onedark

" Mappings
nnoremap <Esc> :nohlsearch<CR>
vnoremap < <gv
vnoremap > >gv
nnoremap <F5> :UndotreeToggle<CR>
nnoremap <Leader>f :Files<CR>
nnoremap <Leader>/ :Rg<CR>
nnoremap <Leader>b :Buffers<CR>

command! FormatJSON %!jq .
command! ReplaceTabsWith2Spaces %s/\t/  /ge
command! ReplaceTabsWith4Spaces %s/\t/    /ge

if executable('rg')
  set grepprg=rg\ --vimgrep
endif

augroup user_config
  autocmd!
  autocmd BufNewFile,BufRead access*.log set syntax=httplog
  autocmd BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$") | exe "normal! g`\"" | endif
augroup END

" Tab completion in the popup menu
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
