"==============================================================================
" Vim profile settings
"==============================================================================

" Set leader, useful for custom commands
let mapleader=","

" General QOL
set encoding=utf-8
set scrolloff=3             " how many lines before/after cursor
set colorcolumn=88          " highlight column for recommended max text length
set title                   " window displays file name
set undofile                " undo tree persists after close
set ttyfast                 " faster character redraw
set lazyredraw              " same as above
set relativenumber          " line numbers are relative
set timeout timeoutlen=1000 ttimeoutlen=100  " fix slow 'O' inserts
set autoread                " autorefresh new file changes
set clipboard=unnamedplus   " route y/d/p through the `+` register. no more "+y !

" Command line completion
set wildmenu
set wildmode=list:longest

" Indent settings
set tabstop=8           " number of spaces equal to Tab
set softtabstop=4
set shiftwidth=4
set expandtab
set smarttab
set autoindent

" Searching
set shortmess-=S        " show number of search matches
set ignorecase
set smartcase
set gdefault            " substitute all, not first in line
set incsearch
set hlsearch
set showmatch

" Folding
set foldmethod=indent   " auto-fold all indented blocks!
set foldlevel=10        " only fold outer functions 
set nofoldenable        " don't enable folds when opening a file

" Remaps
nnoremap <leader><space> :noh<cr>  " clear search highlight
nnoremap <leader>g       :Goyo<cr> " toggle Goyo
nnoremap <up>       <nop>
nnoremap <down>     <nop>
nnoremap <left>     <nop>
nnoremap <right>    <nop>
inoremap <up>       <nop>
inoremap <down>     <nop>
inoremap <left>     <nop>
inoremap <right>    <nop>
nnoremap <C-Left>   :tabprevious<CR>  " go to left tab
nnoremap <C-Right>  :tabnext<CR>     " go to right tab

:nnoremap <F5> "=strftime("%D")."\n\n\n"<CR>Pjjj
:inoremap <F5> <C-R>=strftime("%D")."\n"<CR>jjj

" Plugin remaps
nmap <leader>D <plug>(YCMHover)

" File-specific settings 
autocmd Filetype html       setlocal shiftwidth=2 tabstop=2
autocmd Filetype css        setlocal shiftwidth=2 tabstop=2
autocmd Filetype json       setlocal shiftwidth=2 tabstop=2
autocmd Filetype javascript setlocal shiftwidth=2 tabstop=2
autocmd Filetype markdown   setlocal norelativenumber 

autocmd Filetype text       setlocal norelativenumber
autocmd Filetype text       let &fillchars ..= ',eob: '

command! LightMode set background=light
command! DarkMode set background=dark

" text files are lightmode, all other files are dark
autocmd FileType text setlocal background=light
autocmd FileType * if &ft!='text' | setlocal background=dark | endif

" Vim plugin manager
" https://github.com/junegunn/vim-plug
" ===============================================
call plug#begin()

" Custom theme
Plug 'NLKNguyen/papercolor-theme'

" Code completion
Plug 'ycm-core/YouCompleteMe', { 'do': './install.py' }

" Writing plugin
Plug 'preservim/vim-pencil'

" Distraction-free writing
Plug 'junegunn/goyo.vim'

" Latex plugin
Plug 'lervag/vimtex'

" Linting
Plug 'dense-analysis/ale'

" vim-sneak
Plug 'justinmk/vim-sneak'

" vim-surround
Plug 'tpope/vim-surround'

" python-syntax
Plug 'vim-python/python-syntax'


call plug#end()
" ===============================================

" `gc` to toggle commenting
packadd! comment

" Set color scheme
set background=dark
colorscheme PaperColor

" Initialize vim-pencil by file type
let g:pencil#wrapModeDefault = 'soft'
augroup pencil
    autocmd!
    autocmd FileType markdown   call pencil#init()
    autocmd FileType text       call pencil#init()
augroup END

" VimTeX settings
filetype plugin indent on
syntax enable
let g:vimtex_view_method = 'zathura'

" ALE linting settings
let g:ale_virtualtext_cursor = 'current'
let g:ale_linters = {
\   'python': ['ruff'],
\}

let g:ale_python_ruff_executable = 'uv'
let g:ale_python_ruff_options = 'run ruff'

" let g:ale_fix_on_save = 1

" Goyo settings
"autocmd Filetype text Goyo      " FIXME: starts the window in wrong focus
let g:goyo_height = '90%'

" python-syntax settings
let g:python_highlight_all = 1
" let g:python_highlight_builtins = 1
" let g:python_highlight_exceptions = 1
" let g:python_highlight_doctests = 1
" let g:python_highlight_func_calls = 1
" let g:python_highlight_class_vars = 1
