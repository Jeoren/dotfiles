" General settings
"set nocompatible            " Disable Vi compatibility mode
set encoding=utf-8          " Use UTF-8 encoding
set fileencoding=utf-8      " Files are saved with UTF-8 encoding
set number                  " Show line numbers
"set relativenumber          " Show relative line numbers
set ruler                   " Show the cursor position in the status line
set showcmd                 " Show partial commands in the last line
set cursorline              " Highlight the current line
"set cursorcolumn            " Highlight the column line
set wildmenu                " Enhanced command-line completion
set clipboard=unnamedplus   " Use system clipboard
set nobackup                " close ~ file
set noswapfile              " close swp file

" Tabs and indentation
set tabstop=4               " Number of spaces for a tab
set shiftwidth=4            " Number of spaces for auto-indents
set expandtab               " Use spaces instead of tabs
"set smartindent            " Enable smart indentation
"set autoindent             " Copy indent from current line when starting a new one

" Searching
set ignorecase              " Ignore case while searching
set smartcase               " Use case-sensitive search when uppercase letters are present
set incsearch               " Show search matches as you type
set hlsearch                " Highlight all search results

" Appearance
set wrap                    " Enable line wrapping
set linebreak               " Wrap lines at word boundaries
"set scrolloff=8             " Keep 8 lines visible above/below the cursor
"set sidescrolloff=8         " Keep 8 columns visible to the left/right of the cursor
set laststatus=2            " Always show the status line
set showmatch               " Highlight matching parentheses and brackets

" Performance
set lazyredraw              " Redraw only when necessary
set updatetime=300          " Faster updates for plugins like GitGutter
set timeoutlen=500          " Set key mapping timeout length to 500ms

" Syntax highlighting and file type
syntax on                   " Enable syntax highlighting
filetype plugin indent on   " Enable plugins and indenting for detected file types

" Syntas highlight for virtuoso .cdsinit/.cdsenv files
autocmd BufRead,BufNewFile *.cdsinit set filetype=skill
autocmd BufRead,BufNewFile *.cdsenv set filetype=skill

" Key mappings
"nnoremap <Space> :noh<CR>  " Press space to clear search highlights
"inoremap jj <Esc>          " Use 'jj' to exit insert mode
"nnoremap <C-s> :w<CR>      " Save the file with Ctrl+S
"nnoremap <C-q> :q<CR>      " Quit with Ctrl+Q

" Colorscheme & font
colorscheme desert          " Default colorscheme; customize as needed
set guifont=Monaco\ Nerd\ Font\ Mono\ 12

" Set font encoding for Chinese characters
set fileencodings=utf-8,gb2312,gb18030,gbk,ucs-bom,cp936,latin1
set enc=utf8
set fencs=utf8,gbk,gb2312,gb18030

" Set gvim window size
"if has("gui_running")
"    set lines=42            " Number of rows       
"    set columns=110         " Number of cols
"endif

" Abbreviation
ab always always@(posedge clk, negedge rst_n) begin
ab func function
ab endf endfunction
ab if if ()

" Plugin support (optional, if using vim-plug)
if has('vim_starting')
  call plug#begin('~/.vim/plugged')
    Plug 'vim-scripts/vim-airline-master'
    Plug 'vim-scripts/nerdtree-master'
    Plug 'vim-scripts/verilog_systemverilog.vim-master'
  " Plug 'vim-scripts/indentLine-master'
  call plug#end()
endif

" vim-airline confuguration
let g:airline_powerline_fonts = 1

if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif
" powerline symbols
let g:airline_left_sep = '\ue0b0'
let g:airline_left_alt_sep = '\ue0b1'
let g:airline_right_sep = '\ue0b2'
let g:airline_right_alt_sep = '\ue0b3'
let g:airline_symbols.readonly = '\ue0a2'

" NERDTree configuration
map <F2> :NERDTreeMirror<CR>    "F2 to toggle nerdtree
map <F2> :NERDTreeToggle<CR>
" display dotfiles
let NERDTreeShowHidden=1

"autocmd vimenter * NERDTree    "auto open nerdtree when vim starts

" autoload _vimrc
autocmd! bufwritepost ~/.vimrc source %
