" Run Updates on Start

call plug#begin('~/.config/nvim/plug/')
  " LSP Stuff
  Plug 'neovim/nvim-lspconfig'
  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'hrsh7th/cmp-buffer'
  Plug 'hrsh7th/cmp-path'
  Plug 'hrsh7th/cmp-cmdline'
  Plug 'hrsh7th/nvim-cmp'

  " Format the Menu of LSP
  Plug 'onsails/lspkind.nvim'

  Plug 'anott03/nvim-lspinstall'
  " Show sidebar
  Plug 'majutsushi/tagbar'
  " Syntax Highlighting++
  Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
  " more generic functions for go
  Plug 'ray-x/go.nvim'
  " Snippet Support
  Plug 'SirVer/ultisnips'
  Plug 'quangnguyen30192/cmp-nvim-ultisnips'
  " surroundings
  Plug 'tpope/vim-surround'
  " Git Stuff
  Plug 'tpope/vim-fugitive'
  Plug 'airblade/vim-gitgutter'
  " FZF
  Plug 'junegunn/fzf.vim'
  "Nerdtree
  Plug 'scrooloose/nerdtree'
  " Airline
  Plug 'vim-airline/vim-airline'
  Plug 'vim-airline/vim-airline-themes'
  " Move block / line 
  Plug 'matze/vim-move'
  " Display Line indents
  Plug 'Yggdroot/indentline'
  " Echo Doc displays signature in cmd buf
  Plug 'Shougo/echodoc.vim'
  " Auto Close parenthesis etc..
  Plug 'windwp/nvim-autopairs'
  " Markdown editing
  Plug 'iamcco/markdown-preview.nvim', {'do':'cd app & yarn install'}
  " Undo tree
  Plug 'simnalamburt/vim-mundo'
  " Formatting
  Plug 'sbdchd/neoformat'  
  " lua formatter
  Plug 'mhartington/formatter.nvim'
  " use the default .editorconfig files
  Plug 'editorconfig/editorconfig-vim'
call plug#end()

" Automatically install missing plugins on startup
autocmd VimEnter *
  \  if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
  \|   PlugInstall --sync | q
  \| endif

