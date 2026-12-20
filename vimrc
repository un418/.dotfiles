" ==============================================================================
"  ~/.vimrc — Minimal, portable Vim configuration (macOS-friendly)
" ==============================================================================

" ------------------------------------------------------------------------------
"  General
" ------------------------------------------------------------------------------
set nocompatible                  " Disable legacy Vi compatibility
set encoding=utf-8                " Use UTF-8 as the internal encoding
set backspace=indent,eol,start    " Allow backspacing over everything in insert mode
set hidden                        " Allow switching buffers without saving
set mouse=a                       " Enable mouse support in all modes

" ------------------------------------------------------------------------------
"  Syntax & Colors
" ------------------------------------------------------------------------------
syntax on                         " Enable syntax highlighting
filetype plugin indent on         " Enable filetype detection, plugins and indent rules
set background=dark               " Optimize colors for a dark terminal background

" Enable 24-bit colors only when the terminal supports it (iTerm2, Ghostty, etc.)
if has('termguicolors') && $COLORTERM =~# 'truecolor\|24bit'
  set termguicolors
endif

silent! colorscheme habamax       " Built-in since Vim 9; silently ignored if missing

" ------------------------------------------------------------------------------
"  User Interface
" ------------------------------------------------------------------------------
set number                        " Show line numbers
set ruler                         " Show cursor position in the status line
set showcmd                       " Display incomplete commands
set showmatch                     " Briefly highlight matching brackets
set laststatus=2                  " Always display the status line
set wildmenu                      " Enhanced command-line completion
set scrolloff=5                   " Keep 5 lines visible above/below the cursor

" ------------------------------------------------------------------------------
"  Search
" ------------------------------------------------------------------------------
set hlsearch                      " Highlight all search matches
set incsearch                     " Show matches while typing
set ignorecase                    " Case-insensitive search...
set smartcase                     " ...unless the pattern contains uppercase letters

" ------------------------------------------------------------------------------
"  Indentation
" ------------------------------------------------------------------------------
set tabstop=4                     " Display tabs as 4 spaces
set shiftwidth=4                  " Use 4 spaces for each indentation level
set softtabstop=4                 " Treat 4 spaces as a tab when editing
set expandtab                     " Insert spaces instead of tab characters
set autoindent                    " Carry over indentation from the previous line

" ------------------------------------------------------------------------------
"  Clipboard (macOS)
" ------------------------------------------------------------------------------
" Requires a Vim build with +clipboard (e.g. `brew install vim`)
if has('clipboard')
  set clipboard=unnamed           " Use the macOS system clipboard for yank/paste
endif
