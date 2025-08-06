" Set leader to Space
let mapleader=" "

" NERDTree
map <C-n> :NERDTreeToggle<CR>

" FZF Commands
" Buffers
nmap <leader>bl :Buffers<CR>

" Ripgrep
nmap <F2> :Rg<CR>

" Toggle Line Indentation
nnoremap <C-L> :IndentLinesToggle<CR>

nmap <leader>hn <Plug>(GitGutterNextHunk)
nmap <leader>hp <Plug>(GitGutterPrevHunk)

nmap <F8> :TagbarToggle<CR>

" Call GFiles?
nmap <F7> :GFiles?<CR>
nmap <F6> :Files<CR>
nmap <F12> :GoFillStruct<CR>

nmap <F9> :Random<CR>

if &diff
    map <A-Left> d2o<CR>
    map <A-Right> d3o<CR>
endif
