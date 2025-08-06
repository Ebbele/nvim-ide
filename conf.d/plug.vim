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
  " not working with python3.12 invalid escape Sequences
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
  " Plug 'Shougo/echodoc.vim'
  " Echo Doc Replacement for LSP
  Plug 'ray-x/lsp_signature.nvim'
  Plug 'ray-x/guihua.lua', {'do': 'cd lua/fzy && make' }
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
  " port of zenburn to lua
  "Plug 'phha/zenburn.nvim'
  " High Contrast of phha/zenburn.nvim
  Plug 'asdil12/zenburn.nvim'
  Plug 'HallerPatrick/nvim_todo.vim'
call plug#end()

" Automatically install missing plugins on startup
autocmd VimEnter *
  \  if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
  \|   PlugInstall --sync | q
  \| endif

