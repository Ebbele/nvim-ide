" Set leader to Space
let mapleader=" "

" NERDTree
map <C-n> :NERDTreeToggle<CR>

" FZF Commands
" Buffers
nmap <leader>bl :Buffers<CR>

" Toggle Line Indentation
nnoremap <C-L> :IndentLinesToggle<CR>

nmap <leader>hn <Plug>(GitGutterNextHunk)
nmap <leader>hp <Plug>(GitGutterPrevHunk)

nmap <F8> :TagbarToggle<CR>

" Call GFiles?
nmap <F7> :GFiles?<CR>
nmap <F6> :Files<CR>
