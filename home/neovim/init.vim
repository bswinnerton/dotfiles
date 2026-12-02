"
" Vim settings for @bswinnerton
"

" Plugins are listed and pinned in default.nix. Options for each plugin live in
" config/plugin/*, which Neovim loads automatically.

"-------------------------------------------------------------------------------
" Basics
"-------------------------------------------------------------------------------

syntax on
scriptencoding utf-8
set encoding=utf-8

let mapleader=','                     " Leader - override the default \

set autoread                          " Auto reload changed files
autocmd FocusGained,BufEnter * checktime " Check for external file changes on focus
set wildmenu                          " Tab autocomplete in command mode
set backspace=indent,eol,start        " http://vi.stackexchange.com/a/2163
set laststatus=2                      " Show status line on startup
set splitright                        " Open new splits to the right
set splitbelow                        " Open new splits to the bottom
set lazyredraw                        " Reduce the redraw frequency
set ttyfast                           " Send more characters in fast terminals
set nowrap                            " Don't wrap long lines
set listchars=extends:→               " Show arrow if line continues rightwards
set listchars+=precedes:←             " Show arrow if line continues leftwards
set nobackup nowritebackup noswapfile " Turn off backup files
set noerrorbells novisualbell         " Turn off visual and audible bells
set expandtab shiftwidth=2 tabstop=2  " Two spaces for tabs everywhere
set hlsearch                          " Highlight search results
set ignorecase smartcase              " Search queries intelligently set case
set incsearch                         " Show search results as you type
set timeoutlen=1000 ttimeoutlen=0     " Remove timeout when hitting escape
set showcmd                           " Show size of visual selection
set undofile                          " Enable permenant undo

" Ignored files/directories from autocomplete (and CtrlP)
set wildignore+=*/tmp/*
set wildignore+=*.so
set wildignore+=*.zip
set wildignore+=*/vendor/bundle/*
set wildignore+=*/node_modules/


"-------------------------------------------------------------------------------
" Interface
"-------------------------------------------------------------------------------

set number                " Enable line numbers
set cursorline            " Horizontal crosshair
set cursorcolumn          " Vertical crosshair
set scrolloff=5           " Leave 5 lines of buffer when scrolling
set sidescrolloff=10      " Leave 10 characters of horizontal buffer when scrolling

" Hide horizontal cursor when focus changes
augroup CursorLine
    au!
    au VimEnter * setlocal cursorline
    au WinEnter * setlocal cursorline
    au BufWinEnter * setlocal cursorline
    au WinLeave * setlocal nocursorline
augroup END

" Hide vertical cursor when focus changes
augroup CursorColumn
    au!
    au VimEnter * setlocal cursorcolumn
    au WinEnter * setlocal cursorcolumn
    au BufWinEnter * setlocal cursorcolumn
    au WinLeave * setlocal nocursorcolumn
augroup END


"-------------------------------------------------------------------------------
" Colors & Formatting
"-------------------------------------------------------------------------------

silent! colorscheme tokyonight-storm
"let base16colorspace=256
"set background=dark

" Showcase comments in italics
highlight Comment cterm=italic gui=italic


"-------------------------------------------------------------------------------
" Custom Movement
"-------------------------------------------------------------------------------

" Don't deselect visual block after indent/unindent
vnoremap < <gv
vnoremap > >gv

" Shortcut for <CTRL> + hjkl to traverse panes
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Bash like keys for the Vim command line
cnoremap <C-A> <Home>
cnoremap <C-E> <End>
cnoremap <C-K> <C-U>

" Remap j and k to act as expected when used on long, wrapped, lines
nnoremap j gj
nnoremap k gk


"-------------------------------------------------------------------------------
" Custom Shortcuts
"-------------------------------------------------------------------------------

" Use the space bar to unhighlight search results
nnoremap <silent> <Space> :nohlsearch<CR>

" Redraw the screen
map <silent> <Leader>r :redraw!<CR>

" Quick search
map <Leader>s :Search<Space>

" The following are courtesy of the Core vim course

" Override dot in visual mode to send a 'normal mode' dot
xnoremap . :normal .<CR>

" Use the @ key in visual mode to apply a given macro
xnoremap @ :<C-u>call ExecuteMacroOverVisualRange()<CR>
function! ExecuteMacroOverVisualRange()
  echo "@".getcmdline()
  execute ":'<,'>normal @".nr2char(getchar())
endfunction

"-------------------------------------------------------------------------------
" Neovim-specific configurations
"-------------------------------------------------------------------------------

if has('nvim')
  let $NVIM_TUI_ENABLE_TRUE_COLOR=1

  " Fix vim-tmux-navigator <C-h> https://git.io/viGRU
  nmap <BS> <C-W>h

  " Fix vim-tmux-navigator <C-h> https://git.io/vS5QH
  nmap <BS> :<C-u>TmuxNavigateLeft<CR>

  function! s:fzf_statusline()
    setlocal statusline=\FZF
  endfunction

  autocmd! User FzfStatusLine call <SID>fzf_statusline()

  " base16 colorscheme overrides
  "hi ColorColumn guibg=#2c323d
  "hi CursorColumn guibg=#2f3b44
  "hi CursorLine guibg=#2f3b44
  "hi CursorLineNr cterm=bold
endif


"-------------------------------------------------------------------------------
" Looking for more? Check out config/plugin/* for plugin-specific configuration
"-------------------------------------------------------------------------------

" vim: set syntax=vim:
