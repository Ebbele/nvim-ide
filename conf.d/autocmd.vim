" Open NERDTree default
autocmd vimenter * NERDTree
" Keep NERDTree as single Buffer if non given
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

" Format all On save
autocmd BufWritePre *.sql,*.go,*.php,*.phtml,*.html,*.js,*.jsx,*.ts,*.tsx lua vim.lsp.buf.format(nil, 10000)

" Use prettier to format js
" autocmd BufWritePost *.js,*.ts,*.jsx FormatWrite

" golsp format imports
"autocmd BufWritePre *.go lua require'lsp-conf/go'.imports(1000)
autocmd BufWritePre *.go :GoImports

" Config prettier spacing
autocmd FileType yaml,yml,json,html,proto,javascript,typescript setlocal ts=2 sts=2 sw=2 expandtab
autocmd FileType javascript,typescript setlocal ts=2 sts=2 sw=2

autocmd BufRead,BufNewFile *.jsx set filetype=javascript
autocmd BufRead,BufNewFile *.html.twig,*.pthml setfiletype html
autocmd BufRead,BufNewFile *.tpl.html setfiletype php

autocmd BufAdd,BufRead,BufNewFile */roles/*/tasks/*.yaml,*/roles/*/tasks/*.yml set filetype=yaml.ansible

autocmd BufHidden *.go :TagbarClose
autocmd FileType,BufEnter,WinEnter *.go :TagbarOpen

" Close Terminal and remap fzf buffer close
autocmd TermOpen * :tnoremap <Esc> <C-\><C-n>
autocmd FileType fzf tunmap <Esc>

autocmd BufEnter * :ab fucka 🖕
autocmd BufEnter * :ab metal 🤘
autocmd BufEnter * :ab idunno 🤷
autocmd BufEnter * :ab shit 💩
autocmd BufEnter * :ab bye 👋
autocmd BufEnter * :ab hammertime <ESC>:read ~/.config/nvim/abbrevations/hammertime<CR>i
