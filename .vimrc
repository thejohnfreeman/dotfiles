" Maintainer: John Freeman

" Install vim-plug as the plugin manager:
" curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

set nocompatible

" With the base16-tomorrow colorscheme,
" warnings in JSON are low contrast gray-on-black.
let g:vim_json_warnings = 0

" Space is your <Leader>.
" https://github.com/sheerun/blog/blob/master/_posts/2014-03-21-how-to-boost-your-vim-productivity.markdown
let mapleader=' '

" g:plugs is reserved by vim-plug.
let s:plugins = get(g:, 'plugins', [])

if has('nvim')
  " gc to un/comment target or selection. gcc to un/comment line.
  " Neovim has the mappings built-in since 0.10.
  if !has('nvim-0.10')
    call add(s:plugins, ['tpope/vim-commentary'])
  endif
  " Lightweight, orthogonal status line.
  call add(s:plugins, ['nvim-lualine/lualine.nvim'])
  " Fuzzy search everywhere.
  call add(s:plugins, ['nvim-lua/plenary.nvim'])
  call add(s:plugins, ['nvim-telescope/telescope.nvim'])
  nnoremap <Leader>f :Telescope find_files<Enter>
  nnoremap <Leader>/ :Telescope live_grep<Enter>
  nnoremap <Leader>t :Telescope lsp_document_symbols<Enter>
  nnoremap <Leader>b :Telescope buffers<Enter>
  " Color-code matching delimiters.
  call add(s:plugins, ['HiPhish/rainbow-delimiters.nvim'])
  " A better file explorer.
  call add(s:plugins, ['stevearc/oil.nvim'])
else
  " Separate calls because we cannot easily stretch a list across multiple lines.
  " Better default settings for Vim. Already default in NeoVim.
  call add(s:plugins, ['tpope/vim-sensible'])
  " [q / ]q = prev / next quickfix.
  call add(s:plugins, ['tpope/vim-unimpaired'])
  " Vim ships an optional `comment` package since 9.1.
  if empty(globpath(&packpath, 'pack/*/opt/comment'))
    call add(s:plugins, ['tpope/vim-commentary'])
  else
    packadd! comment
  endif
  " Lightweight, orthogonal status line.
  call add(s:plugins, ['itchyny/lightline.vim'])
  " Fuzzy search everywhere.
  call add(s:plugins, ['junegunn/fzf'])
  call add(s:plugins, ['junegunn/fzf.vim'])
  nnoremap <Leader>f :Files<Enter>
  nnoremap <Leader>/ :Rg<Enter>
  nnoremap <Leader>t :Vista finder<Enter>
  nnoremap <Leader>b :Buffers<Enter>
  " Color-code matching delimiters.
  call add(s:plugins, ['luochen1990/rainbow'])
  let g:rainbow_active = 1
  " A better file explorer.
  call add(s:plugins, ['tpope/vim-vinegar'])
endif

" Expand and shrink visual selections.
" Neovim 0.12 has built-in an / in (outer / inner syntax node).
if !has('nvim-0.12')
  call add(s:plugins, ['terryma/vim-expand-region'])
  xmap an <Plug>(expand_region_expand)
  xmap in <Plug>(expand_region_shrink)
endif

" Vim and NeoVim have different default plugin folders:
" split(&runtimepath, ',')[0] . '/plugged' = '~/.vim/plug/plugged' and
" stdpath('data') . '/plugged' = '~/.local/share/nvim/plugged', respectively.
" Plugins can coexist in the same folder,
" and Vim will just load the ones it knows about,
" but they must all be registered
" between one pair of calls to plug#begin() and plug#end().
" That call must happen in .vimrc, which means
" NeoVim must pass its additions as a global variable.
set runtimepath^=~/.vim/plug
silent! if plug#begin('~/.vim/plugged')
  for s:plugin in s:plugins
    call call('plug#', s:plugin)
  endfor
  " Make '.' work for plugins.
  Plug 'tpope/vim-repeat'
  " Text objects for parameters/arguments.
  " Plug 'wellle/targets.vim'
  " ALL the color schemes!
  Plug 'tinted-theming/tinted-vim'
  " Remind me of register contents when I press `"`.
  Plug 'junegunn/vim-peekaboo'
  " Remind me of mark targets when I press ```.
  Plug 'Yilin-Yang/vim-markbar'
  " Context-sensitive absolute and relative line numbering.
  Plug 'jeffkreeftmeijer/vim-numbertoggle'
  " Seamless C-h/j/k/l between vim windows and tmux panes.
  Plug 'christoomey/vim-tmux-navigator'
  " Case-preserving substitution.
  Plug 'tpope/vim-abolish'
  " yank-then-surround-with ('ys'), change ('cs'), or delete ('ds') delimiters.
  Plug 'tpope/vim-surround'
  " Use tmux as a REPL.
  Plug 'jpalardy/vim-slime'
  " Mark diff in the gutter.
  Plug 'mhinz/vim-signify'
  " Tag bar.
  Plug 'liuchengxu/vista.vim'
  " Tame the quickfix window.
  Plug 'romainl/vim-qf'
  call plug#end()
endif

" Execute vim-sensible now, instead of after .vimrc.
runtime! plugin/sensible.vim

" Discarded plugins.
" 2025-01-21 | nathanaelkane/vim-indent-guides
"              1. Doesn't cross blank lines.
"              2. Doesn't play well with `cursorline`.
" 2025-01-21 | airblade/vim-gitgutter
"              Generally regarded as slow.
" 2026-10-12 | flazz/vim-colorschemes
"              Abandoned in September 2021.

" TODO: vim-stay (preserve buffer state)
" TODO: majutsushi/tagbar OR liuchengxu/vista.vim
" TODO: kana/vim-textobj-user ("argument" text objects?)
" TODO: rstacruz/sparkup OR emmetio/emmet (HTML completion and editing)
" TODO: xolox/vim-session
" TODO: rbong/flog
" TODO: vim-autoformat/vim-autoformat


" Be quiet.
set visualbell


" Mappings
" ========

nmap <Leader>c <Plug>SlimeMotionSend
" Make a Markdown link.
vnoremap <Leader>l c[<C-R>"]()<Esc>
" Make inline code in Markdown.
vnoremap <Leader>` c`<C-R>"`<Esc>
nmap <Leader>` ysiw`
" Make bold text in Markdown.
vnoremap <Leader>8 c**<C-R>"**<Esc>
nmap <Leader>8 ysiw*l.
" Save.
nnoremap <Leader>w :w<Enter>
nnoremap <Leader>n :wn<Enter>
" Quit.
nnoremap <Leader>q :q<Enter>
" Format paragraph.
nnoremap <Leader>= gqap
" Close distractions.
nnoremap <Leader><Leader> :cclose<Enter>:lclose<Enter>:pclose<Enter>:noh<Enter>

nnoremap <Down> :lnext<Enter>
nnoremap <Up>   :lprev<Enter>

" Make Escape work in terminal mode.
" https://vi.stackexchange.com/a/4922/1176
tnoremap <Esc> <C-\><C-n>

" More memorable navigation.
nnoremap <silent> <Backspace> <C-O>
nnoremap <silent> <S-Backspace> <C-I>
nnoremap <silent> <C-.> <C-I>
nnoremap <silent> <C-,> <C-O>
nnoremap <silent> <Right> <C-I>
nnoremap <silent> <Left> <C-O>

" Enable vim-slime from insert mode.
inoremap <silent> <C-C><C-C> <C-O>:SlimeSend<Enter>

" Expand and shrink visual selections.
xmap v an
xmap V in

" Make Y behave as expected.
nnoremap Y y$

" Do what I mean, not what I say.
inoremap <F1> <Esc>
vnoremap <F1> <Esc>
nnoremap q: :q
command! E e
command! Q q
command! W w
command! Wq wq

" Language Server Mappings
" ------------------------

" Protect these mappings from vim-unimpaired.
let g:nremap = {"[e": "", "]e": "", "[r": "", "]r": ""}


" Completion
" ==========

" inoremap <expr> <silent> <Tab> pumvisible() ? "\<C-n>" : \<Tab>"
" inoremap <expr> <silent> <S-Tab> pumvisible() ? "\<C-p>" : "\<BS>"
" inoremap <expr> <silent> <Enter> pumvisible() ? "\<C-y>" : "\<Enter>"

set completeopt=
" Match completions fuzzily.
silent! set completeopt+=fuzzy
" Use the popup menu for insert-mode completions.
set completeopt+=menu
" Use the popup menu even when there is only one match.
set completeopt+=menuone
" Show extra information about the completion in the preview window.
set completeopt+=preview
" Do not insert text for a match until one is selected.
set completeopt+=noselect
" Do not automatically select a match in the menu.
set completeopt+=noinsert


" Registers
" =========

" Yank to and paste from the system clipboard by default.
" On Linux, `unnamed` goes to `XA_PRIMARY`,
" and `unnamedplus` goes to `XA_CLIPBOARD`.
" `XA_PRIMARY` stores the mouse selection.
" VMware Workstation should sync the Windows clipboard
" with `XA_PRIMARY` and `XA_CLIPBOARD`.
set clipboard+=unnamedplus

" Do not overwrite the default register when changing text.
noremap c "_c
noremap cc "_cc
noremap C "_C

" Do not overwrite the default register when pasting over a selection.
function! PasteButPreserve()
  if col('.') == col('$') - 1
    return '"_dp'
  else
    return '"_dP'
  endif
endfunction
xnoremap <expr> p PasteButPreserve()
xnoremap <expr> P PasteButPreserve()


" Display
" =======

" For performance.
set lazyredraw

" Keep one line visible above and below the cursor.
set scrolloff=1

" We show the mode in the status line instead of the command line.
set noshowmode

" Highlight the row I am on.
set cursorline
" Highlight the linebreak column.
set colorcolumn=+1

" Show relative numbers for every line except mine.
set relativenumber
set number

" Subtly highlight some invisible characters.
set list
set listchars-=trail:-

" Show trailing whitespace only when not in insert mode.
augroup trailing
  autocmd!
  autocmd InsertEnter * :set listchars-=trail:⌴
  autocmd InsertLeave * :set listchars+=trail:⌴
augroup END

" Show when a line continues past the left or right edge of the window.
set listchars+=extends:>
set listchars+=precedes:<

let g:signify_vcs_list = ['git']

" Show changed lines as a yellow tilde.
let g:signify_sign_change = '~'
augroup colors
  autocmd!
  autocmd ColorScheme *
        \ highlight SignifySignChange guifg=#f0c674 ctermfg=3 |
        \ highlight NonText guifg=#4a4a59 |
        \ highlight SpecialKey guifg=#4a4a59
augroup END

" Formatting
" ==========

set expandtab
" Separate sentences with only one space when joining lines.
set nojoinspaces
set shiftwidth=2
set softtabstop=2
set tabstop=2
set textwidth=78

" Insert comment leader when pressing <Enter> in Insert mode.
set formatoptions+=r
" Insert comment leader when opening a new line in Normal mode.
set formatoptions+=o
" Do not wrap lines that were long when Insert mode was entered.
set formatoptions+=l
" Break before a one-letter word instead of after.
set formatoptions+=1

" Do not fold anything less than 3 lines.
set foldminlines=3
" Start with most folds open.
set foldlevel=8

" Make vim-commentary use C++-style comments instead of C-style comments.
" https://github.com/tpope/vim-commentary/issues/15#issuecomment-23127749
augroup filetypes
  autocmd!
  autocmd FileType c,cpp,cs,java setlocal commentstring=//\ %s shiftwidth=4 tabstop=4
  autocmd FileType bzl setlocal shiftwidth=4 tabstop=4
augroup END


" Search
" ======

set hlsearch
set incsearch
" Make incremental search case-insensitive by default.
nnoremap / /\c


" Sessions & Windows
" ==================

" Put the swap file next to the opened file.
set directory=.

" Do not keep a backup file (use version control instead).
set nobackup
" Turn off safe-write for Parcel.
" https://github.com/parcel-bundler/parcel/issues/382#issuecomment-353644874
set nowritebackup

" Match tmux's split direction.
set splitright
set splitbelow

" Resize splits when window resized.
augroup splits
  autocmd!
  autocmd VimResized * :wincmd =
augroup END

" Return to where we left the file (unless it is a Git commit message).
augroup cursor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") > 0 && line("'\"") <= line("$")
        \     && index(['gitcommit', 'gitrebase'], &filetype) < 0 |
        \   execute "normal! g'\"zzzv" |
        \ endif
augroup END


" vim-slime
" =========

if !empty($TMUX)
  let g:slime_target = 'tmux'
  let g:slime_default_config = {
        \ 'socket_name': split($TMUX, ',')[0],
        \ 'target_pane': ':.2'
        \}
endif


" Reload
" ======

" `Reload()` is a function to reload the .vimrc to get a new list of plugins,
" install all the plugins, then reload the .vimrc again to load the new
" plugins. It has some scaffolding with the global variable `g:reloading` so
" that it can be redefined, but not when it is already running.

if !exists('g:reloading')
  let g:reloading = 0
endif

if !g:reloading
  function! Reload()
    let g:reloading = 1
    :source $MYVIMRC
    :PlugInstall
    :sleep 1
    :execute 'quit'
    :execute "normal! \<C-w>\<C-p>"
    :source $MYVIMRC
    let g:reloading = 0
  endfunction
endif

command! Reload :call Reload()


" Colors
" ======

if &term =~ '256color'
  " Disable Background Color Erase (BCE) so that color schemes
  " render properly when inside 256-color tmux and GNU screen.
  " https://sunaku.github.io/vim-256color-bce.html
  " http://snk.tuxfamily.org/log/vim-256color-bce.html
  set t_ut=
endif
silent! set termguicolors
set background=dark
try
  colorscheme base16-tomorrow-night
catch
endtry

let g:lightline = {
  \ 'colorscheme': 'Tomorrow_Night',
  \ 'inactive': { 'left': [['relativepath', 'modified']] },
  \ }

let g:lightline.active = {
  \ 'left': [
  \   ['mode'],
  \   ['relativepath', 'modified'],
  \ ],
  \ 'right': [
  \   ['lineinfo'],
  \   ['percent'],
  \   ['fileformat', 'fileencoding', 'filetype'],
  \ ],
  \ }


" Projects
" ========

" Let me override Vim settings within a project by searching for a `vimrc`.
function! ConfigureVim()
  try
    let l:vimrc = findfile('vimrc', expand('%:p:h') . ';')
    exec 'source ' . l:vimrc
    echo 'sourced ' . l:vimrc
  catch
  endtry
endfunction

augroup vimrc
  autocmd!
  autocmd BufRead * call ConfigureVim()
augroup END
