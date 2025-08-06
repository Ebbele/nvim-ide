" init.vim used as entrypoint 
" load all config files from conf.d
source ~/.config/nvim/conf.d/plug.vim
source ~/.config/nvim/conf.d/commands.vim
source ~/.config/nvim/conf.d/settings.vim
source ~/.config/nvim/conf.d/autocmd.vim
source ~/.config/nvim/conf.d/keymap.vim
source ~/.config/nvim/conf.d/color.vim
source ~/.config/nvim/conf.d/lsp.vim

" missing providers, disable for now
let g:loaded_ruby_provider = 0
let g:loaded_perl_provider = 0
