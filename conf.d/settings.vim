set backupcopy=yes
set cmdheight=2
set completeopt=menuone,noinsert,noselect
set cursorline
set directory=~/.swp
set encoding=utf-8
set expandtab
set fileformat=unix
set foldcolumn=2
" Let Treesitter fold
set foldexpr=nvim_treesitter#foldexpr()
set foldlevel=2
set foldmethod=expr
set hidden
set mouse=n
set nowritebackup
set number relativenumber
set shortmess+=c
set signcolumn=yes
set smartindent
set tabstop=4 softtabstop=4 shiftwidth=4
set undodir=~/.undo
set undofile
set updatetime=150

" Fix Duplicate $ on php lsp omnicomplete
set iskeyword +=$
" Plugin related config
" Airline
let g:airline_theme="badwolf"
let g:airline_powerline_fonts = 1
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif
let g:airline_symbols.linenr = "≡"
let g:airline_symbols.whitespace = 'Ξ'

" Nerdtree
let g:NERDTreeChDirMode=2 " Chdir on dir enter
let g:NERDTreeDirArrows=0
let g:NERDTreeShowHidden=1
let g:NERDTreeGitStatusEnable=1
let g:NERDTreeGitStatusUpdateOnWrite=1

" Move block / line
let g:move_key_modifier='A'
let g:move_auto_indent=0

" Enable Echodoc default
" Show as Floating Window
let g:echodoc#enable_at_startup = 1
let g:echodoc#type = 'virtual'

" Markdown Preview Settings
let g:mkdp_auto_start = 1
let g:mkdp_auto_close = 1
let g:mkdp_browser="chromium"
let g:mkdp_page_title = '${name}'

" Enabled indentline
let g:indentLine_enabled=2

" lsp completion settings
let g:completion_matching_strategy_list = ['exact', 'substring', 'fuzzy', 'all']
let g:completion_enable_snippet = 'UltiSnips'
let g:completion_enable_auto_paren = 1

" gitgutter
let g:gitgutter_highlight_linenrs=1
let g:gitgutter_grep = 'rg'


" Show soft and hard line limit
let &colorcolumn="80,".join(range(120,999),",")

