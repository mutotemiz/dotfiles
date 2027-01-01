" ==========================================
" Reading & Display
" ==========================================
set number              " Show line numbers
syntax on               " Enable syntax highlighting
set scrolloff=10        " Always keep 10 lines visible above/below cursor
set wrap                " Soft-wrap long lines instead of scrolling sideways
set linebreak           " Wrap at word boundaries, not mid-word
set termguicolors       " True 24-bit colors to match Ghostty

" ==========================================
" Comprehensive Status Line (Info Line)
" ==========================================
set laststatus=2        " Always show the status line
set showmode            " Show current mode (-- INSERT --, -- VISUAL --)
set ruler               " Show cursor position in bottom right
set statusline=%f\ %m%r%h%w\ %=%y\ [%{&fileencoding?&fileencoding:&encoding}]\ [%{&fileformat}]\ %l/%L\ (%p%%)\ col:%c

" ==========================================
" Editing & Search Comfort
" ==========================================
set tabstop=4           " Display tabs as 4 spaces
set shiftwidth=4        " Indent size of 4 spaces
set expandtab           " Insert spaces instead of hard tabs
set autoindent          " Keep indentation when pressing Enter
set ignorecase          " Case-insensitive search...
set smartcase           " ...unless you type an uppercase letter
set incsearch           " Jump to matches as you type
set hlsearch            " Highlight all search matches
set mouse=a             " Allow mouse clicking/scrolling inside Vim

" ==========================================
" Navigation (Arrow keys work everywhere)
" ==========================================
" Move visually line-by-line through wrapped lines
nnoremap <Up> gk
nnoremap <Down> gj

" ==========================================
" Clipboard (Copy with Ctrl+C in Visual mode)
" ==========================================
vnoremap <C-c> "+y
" Optional: paste with Ctrl+V in Insert mode (uncomment if you want it)
" inoremap <C-v> <C-r>+

" ==========================================
" Cursor Shape & Color by Mode (Ghostty)
" ==========================================
let &t_SI = "\e[6 q\e]12;#73ba25\x7"   " Insert mode: bar + green cursor
let &t_SR = "\e[4 q\e]12;#f44336\x7"   " Replace mode: underline + red cursor
let &t_EI = "\e[2 q\e]12;#D70A53\x7"   " Normal mode: block + Debian red cursor

" Visual mode (v, V, Ctrl+V): block + amber/yellow cursor
augroup CursorModeColors
  autocmd!
  autocmd ModeChanged *:[vV\x16]* silent !printf "\e[2 q\e]12;\#FFD43B\x7" > /dev/tty
  autocmd ModeChanged [vV\x16]*:n silent !printf "\e[2 q\e]12;\#D70A53\x7" > /dev/tty
  autocmd VimLeave * silent !printf "\e[2 q\e]112\x7" > /dev/tty
augroup END
