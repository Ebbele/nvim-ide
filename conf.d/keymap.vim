" Set leader to Space
let mapleader=" "

imap <silent> <c-space> <Plug>(completion_trigger)

" NERDTree
map <C-n> :NERDTreeToggle<CR>

" FZF Commands
" Buffers
nmap <leader>bl :Buffers<CR>

" Toggle Line Indentation
nnoremap <C-I> :IndentLinesToggle<CR>

" Remap <CR> to <C-y> if pum visible
inoremap <expr> <CR> pumvisible() ? "\<C-Y>" : "\<CR>"
inoremap <expr> <C-j> pumvisible() ? "\<C-n>" : "\<C-j>"
inoremap <expr> <C-k> pumvisible() ? "\<C-p>" : "\<C-k>"

nmap <leader>hn <Plug>(GitGutterNextHunk)
nmap <leader>hp <Plug>(GitGutterPrevHunk)

nmap <F8> :TagbarToggle<CR>

" Call GFiles?
nmap <F7> :GFiles?<CR>
nmap <F6> :Files<CR>
