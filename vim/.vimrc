" ==========================================
" Reading & Display
" ==========================================
set number              " Show line numbers
syntax on               " Enable syntax highlighting
set scrolloff=10        " Always keep 10 lines visible above/below cursor
set wrap                " Soft-wrap long lines instead of scrolling sideways
set linebreak           " Wrap at word boundaries, not mid-word
set termguicolors       " True 24-bit colors to match Ghostty
set background=dark
set cursorline          " Highlight the current line

" Vim may not enable true color by itself when TERM=xterm-ghostty
if &term =~# 'ghostty'
  let &t_8f = "\e[38;2;%lu;%lu;%lum"
  let &t_8b = "\e[48;2;%lu;%lu;%lum"
endif

" ==========================================
" openSUSE Colors
" ==========================================
" Green #73BA25   Teal #35B9AB   Blue #21A4DF   Dark blue #173F4F
function! s:OpenSuseColors() abort
  " Editor
  hi Normal       guifg=#E8F1F2 guibg=#0C232D 
  hi EndOfBuffer  guifg=#3F6E7D guibg=#0C232D
  hi LineNr       guifg=#6F9AA6 guibg=NONE
  hi CursorLine   gui=NONE cterm=NONE guibg=#143644
  hi CursorLineNr gui=bold guifg=#73BA25 guibg=#143644
  hi Visual       guifg=#102C38 guibg=#21A4DF
  hi Search       guifg=#102C38 guibg=#35B9AB
  hi IncSearch    gui=bold cterm=bold guifg=#102C38 guibg=#73BA25
  hi CurSearch    gui=bold guifg=#102C38 guibg=#73BA25
  hi MatchParen   gui=bold guifg=#73BA25 guibg=#2B6478

  " Status line, splits, menus
  hi StatusLine   gui=bold cterm=bold guifg=#102C38 guibg=#73BA25
  hi StatusLineNC gui=NONE cterm=NONE guifg=#B7CDD3 guibg=#102C38
  hi VertSplit    gui=NONE cterm=NONE guifg=#35B9AB guibg=NONE
  hi ModeMsg      gui=bold guifg=#73BA25
  hi Pmenu        guifg=#E8F1F2 guibg=#102C38
  hi PmenuSel     guifg=#102C38 guibg=#73BA25

  " Syntax
  hi Comment      gui=italic guifg=#8FB0BA
  hi Constant     guifg=#A5DB6A
  hi Identifier   gui=NONE cterm=NONE guifg=#6FD6CB
  hi Function     guifg=#5CC4EE
  hi Statement    gui=bold guifg=#73BA25
  hi PreProc      guifg=#35B9AB
  hi Type         gui=NONE guifg=#21A4DF
  hi Special      guifg=#C5E8A0
  hi Todo         gui=bold guifg=#102C38 guibg=#35B9AB
endfunction

augroup OpenSuseTheme
  autocmd!
  autocmd ColorScheme * call s:OpenSuseColors()
augroup END
call s:OpenSuseColors()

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
let &t_SI = "\e[6 q\e]12;#73BA25\x7"   " Insert mode: bar + openSUSE green
let &t_SR = "\e[4 q\e]12;#F44336\x7"   " Replace mode: underline + red (warning)
let &t_EI = "\e[2 q\e]12;#35B9AB\x7"   " Normal mode: block + teal

" Visual mode (v, V, Ctrl+V): block + openSUSE blue cursor
augroup CursorModeColors
  autocmd!
  autocmd ModeChanged *:[vV\x16]* silent !printf "\e[2 q\e]12;\#21A4DF\x7" > /dev/tty
  autocmd ModeChanged [vV\x16]*:n silent !printf "\e[2 q\e]12;\#35B9AB\x7" > /dev/tty
  autocmd VimLeave * silent !printf "\e[2 q\e]112\x7" > /dev/tty
augroup END
