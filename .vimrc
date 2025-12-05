syntax on

set number
set nocompatible

set autoindent
set nohidden
set shiftwidth=2
set tabstop=2
set expandtab
set nobackup
set scrolloff=10
set nowrap
set showmode
set hlsearch

set colorcolumn=90
highlight ColorColumn ctermbg=Red

" remap the leader key to ' '
let mapleader = " "

" Some keyboard shortcuts
" Open Netrw (OPEN FILE)
" nnoremap <leader>of :write<CR>:Explore<CR>
" Open .vimrc (EDIT VIM)
nnoremap <leader>ev :split<CR><c-w>j<CR> :e ~/.vimrc<CR>

" Select Word under cursor ((s)elect (w)ord)
nnoremap sw viw
" Select line under cursor ((s)elect (l)ine) 
nnoremap sl ^v$
" Move the line under cursor down one line.
nnoremap - ddp
" Move the line under cursor up one line. (mapped to + but lower case)
nnoremap = kddpk
" Create a new line below the cursor.
nnoremap nl o<ESC>

" Automatically write buffer when leaving insert mode
" inoremap <ESC> <ESC>:w<CR>

" autocomplete
" inoremap <Down> <c-n>
" inoremap <Up> <c-p>
inoremap qw <c-n>
inoremap wq <c-p>


" Create a split to the right and take focus
nnoremap <leader>L :vsplit<CR><c-w>l<CR>
" Create a split to the left and take focus
nnoremap <leader>H :vsplit<CR><c-w>l<c-w>H<CR>
" Create a split above and take focus
nnoremap <leader>K :split<CR><c-w>j<c-w>K<CR>
" Create a split below and take focus
nnoremap <leader>J :split<CR><c-w>j<CR>

" Resize panels
nnoremap <Up> :resize +2<CR>
nnoremap <Down> :resize -2<CR>
nnoremap <Right> :vertical resize +2<CR>
nnoremap <Left> :vertical resize -2<CR>

" Take focus of left panel
nnoremap <leader>h <c-w>h
" Take focus of right panel
nnoremap <leader>l <c-w>l
" Take focus of above panel
nnoremap <leader>k <c-w>k
" Take focus of lower panel
nnoremap <leader>j <c-w>j

" Autocompleting braces.
inoremap { {}<ESC>i

" HABIT BREAKERS
inoremap <esc> <nop>
inoremap jk <esc>
" nnoremap <Up> <nop>
" nnoremap <Right> <nop>
" nnoremap <Left> <nop>
" nnoremap <Down> <nop>
inoremap <Up> <nop>
inoremap <Left> <nop>
inoremap <Right> <nop>
inoremap <Down> <nop>

" Automatically add a file comment block
" nnoremap @@ i//<CR>// Created by Andrew Rafe <ESC>:put =strftime('%c')<CR>i//<CR>//<CR>//<ESC>ka

" SETTING OF THE STATUS LINE
function! GetModeText()
  let l:mode = mode()
  let l:message = ''
  if l:mode == 'n'
    let l:message = 'NORMAL MODE'
  elseif l:mode == 'i'
    let l:message = 'INSERT MODE'
  elseif l:mode == 'c'
    let l:message = 'COMMAND MODE'
  elseif l:mode == 'v'
    let l:message = 'VISUAL MODE'
  elseif l:mode == 'V'
    let l:message = 'VISUAL LINE MODE'
  elseif l:mode == ''
    let l:message = 'VISUAL BLOCK MODE'
  else
    let l:message = l:mode
  endif
  return l:message
endfunction

" see :help statusline for more info
highlight StatusLine guibg=Red guifg=White
" sets left side to show mode, middle to show line and column number and right side to filename.
set statusline=%{GetModeText()}%=line:%l,\col:%c%=%f

set laststatus=2
