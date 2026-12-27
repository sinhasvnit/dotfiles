" ============================================================
"  ~/.vimrc  -  Vim config for competitive programming
"  Leader key: ,   (comma)
" ============================================================


" ============================================================
"                    GENERAL SETTINGS
" ============================================================
set nocompatible                " Disable Vi compatibility (use full Vim features)
filetype plugin indent on       " Detect file type, load its plugins and indent rules
syntax on                       " Enable syntax highlighting

set number                      " Show absolute line number on current line
set relativenumber              " Show relative numbers on other lines (for 5j, 3k jumps)
set cursorline                  " Highlight the line the cursor is on
set showmatch                   " Briefly jump to the matching bracket when one is typed
set laststatus=2                " Always show the status line
set ruler                       " Show cursor position (line, column)
set showcmd                     " Show partially typed commands in the bottom right
set wildmenu                    " Nicer Tab-completion menu in the command line


" ============================================================
"                    INDENTATION
" ============================================================
set autoindent                  " Copy indent from the previous line
set smartindent                 " Add extra indent after { and similar
set cindent                     " C/C++ style automatic indenting

set expandtab                   " Insert spaces instead of tab characters
set tabstop=4                   " A tab character is displayed as 4 columns
set shiftwidth=4                " Indent size for >>, << and auto-indent
set softtabstop=4               " Tab/Backspace in insert mode move 4 spaces


" ============================================================
"                    SEARCH
" ============================================================
set ignorecase                  " Search is case-insensitive...
set smartcase                   " ...unless the pattern contains a capital letter
set hlsearch                    " Highlight all search matches
set incsearch                   " Show matches while typing the pattern

" Press Enter in normal mode to clear search highlighting
nnoremap <silent> <CR> :nohlsearch<CR>


" ============================================================
"                    FILES & BACKUP
" ============================================================
set noswapfile                  " Don't create .swp files
set nobackup                    " Don't create backup~ files
set undofile                    " Keep undo history even after closing a file
set undodir=~/.vim/undodir      " Where undo history is stored
set autoread                    " Reload a file if it changes outside Vim
set encoding=utf-8              " Use UTF-8 internally

" Create the undo directory automatically if it doesn't exist
if !isdirectory(expand('~/.vim/undodir'))
    call mkdir(expand('~/.vim/undodir'), 'p')
endif


" ============================================================
"                    PERFORMANCE
" ============================================================
set lazyredraw                  " Don't redraw the screen during macros/scripts
set ttyfast                     " Assume a fast terminal connection
set timeoutlen=500              " Wait 500ms for the next key in a mapping
set ttimeoutlen=10              " Wait only 10ms for key codes (makes Esc instant)


" ============================================================
"                    LEADER KEY
" ============================================================
let mapleader = ","             " Use comma as the leader key


" ============================================================
"                    CLIPBOARD
" ============================================================
" ,c  ->  copy the entire file to the system clipboard (cursor doesn't move)
nnoremap <leader>c :%y+<CR>

" ,y  ->  copy the visual selection to the system clipboard
"         (original had an extra "za" at the end, which toggles a fold and
"          gives an error when no fold exists, so it was removed)
vnoremap <leader>y "+y

" ,p  ->  paste from the system clipboard
nnoremap <leader>p "+p


" ============================================================
"                    COMPETITIVE PROGRAMMING (C++)
" ============================================================
" Uses % (current file) and %:r (file name without extension).
" Flags: C++17, -O2 optimization, and strict warnings.

" ,r  ->  compile and run (no input file)
nnoremap <leader>r :update<CR>:!clear && printf "=====  OUTPUT  =====\n" && g++ -std=c++17 -O2 -Wall -Wextra -Wshadow -Wconversion -o %:r % && ./%:r && printf "\n====================\n"<CR>

" ,f  ->  compile and run with input from input.txt
nnoremap <leader>f :update<CR>:!clear && printf "=====  OUTPUT  =====\n" && g++ -std=c++17 -O2 -Wall -Wextra -Wshadow -Wconversion -o %:r % && ./%:r < input.txt && printf "\n====================\n"<CR>

" ,t  ->  compile, run with input.txt, and show how long it took
nnoremap <leader>t :update<CR>:!clear && printf "=====  TIME  =====\n" && g++ -std=c++17 -O2 -Wall -Wextra -Wshadow -Wconversion -o %:r % && time ./%:r < input.txt && printf "\n==================\n"<CR>

" ,o  ->  compile, run with input.txt, save the result to output.txt and print it
nnoremap <leader>o :update<CR>:!clear && g++ -std=c++17 -O2 -Wall -Wextra -Wshadow -Wconversion -o %:r % && ./%:r < input.txt > output.txt && printf "\n===  Saved to output.txt  ===\n" && cat output.txt<CR>

" ,d  ->  compile with debug flags (-g -O0) and open in gdb
nnoremap <leader>d :update<CR>:!clear && g++ -std=c++17 -g -O0 -Wall -Wextra -o %:r % && gdb ./%:r<CR>


" ============================================================
"                    PYTHON & JAVASCRIPT
" ============================================================
" ,q  ->  save and run the current Python file
nnoremap <leader>q :w<CR>:!clear && printf "=====  OUTPUT  =====\n" && python3 % && printf "====================\n"<CR>

" ,e  ->  save and run the current Python file with input from input.txt
nnoremap <leader>e :w<CR>:!clear && printf "=====  OUTPUT  =====\n" && python3 % < input.txt && printf "====================\n"<CR>

" ,j  ->  save and run the current JavaScript file with Node
nnoremap <leader>j :w<CR>:!clear && printf "=====  OUTPUT  =====\n" && node % && printf "====================\n"<CR>


" ============================================================
"                    C++ TEMPLATE COMMAND
" ============================================================
" :Cpp foo  ->  copies ~/tem.cpp to foo.cpp and opens it
command! -nargs=1 Cpp execute '!cp ~/tem.cpp ' . <q-args> . '.cpp' | execute 'edit ' . <q-args> . '.cpp'




" ============================================================
"                    FORMATTING & NAVIGATION
" ============================================================
" ,m  ->  save, then auto-indent the whole file (gg = go to top, =G = indent to end)
nnoremap <leader>m :w<CR>gg=G

" Move between split windows with Ctrl + h/j/k/l
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k

" In visual mode, move the selected lines down (J) or up (K) and re-indent them
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Jump to the start (H) or end (L) of the line
nnoremap H ^
nnoremap L $

" Keep some lines/columns visible around the cursor when scrolling
set scrolloff=8
set sidescrolloff=15


" ============================================================
"                    QUALITY OF LIFE
" ============================================================
" Ctrl+S saves (in insert mode it saves and returns to insert mode)
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>a

" Ctrl+Q quits the current window
nnoremap <C-q> :q<CR>

" ,v  ->  vertical split     ,h  ->  horizontal split
nnoremap <leader>v :vsp<CR>
nnoremap <leader>h :sp<CR>

" ,ev  ->  edit ~/.vimrc      ,sv  ->  reload ~/.vimrc without restarting
nnoremap <leader>ev :e ~/.vimrc<CR>
nnoremap <leader>sv :source ~/.vimrc<CR>


" ============================================================
"                    SMART BRACKETS
" ============================================================
" Auto-close brackets and quotes, leaving the cursor inside the pair
inoremap { {}<Left>
inoremap ( ()<Left>
inoremap [ []<Left>
inoremap " ""<Left>
inoremap ' ''<Left>

" Pressing Enter right after an opening bracket creates an indented block
" with the closing bracket on its own line below
inoremap {<CR> {<CR>}<Esc>O
inoremap (<CR> (<CR>)<Esc>O
inoremap [<CR> [<CR>]<Esc>O


" ============================================================
"                    STATUS LINE
" ============================================================
" Layout:  file name [modified]            line/total | column | filetype | percent
set statusline=
set statusline+=\ %f            " File path
set statusline+=\ %m            " [+] if the file has unsaved changes
set statusline+=%=              " Switch to the right-hand side
set statusline+=\ %l/%L         " Current line / total lines
set statusline+=\ \|\ %c        " Column number
set statusline+=\ \|\ %y        " File type, e.g. [cpp]
set statusline+=\ \|\ %P%%      " Percentage through the file
