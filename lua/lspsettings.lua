local cmp = require'cmp'
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
local autopair = require('nvim-autopairs').setup{
    enable_moveright  = false
}


on_attach = function(client, bufnr)
    local lspkind = require('lspkind')
    cmp.setup({
        mapping = {
            ['<C-b>'] = cmp.mapping.scroll_docs(-4),
            ['<C-f>'] = cmp.mapping.scroll_docs(4),
            ['<C-j>'] = cmp.mapping.select_next_item(),
            ['<C-n>'] = cmp.mapping.select_next_item(),
            ['<C-k>'] = cmp.mapping.select_prev_item(),
            ['<C-p>'] = cmp.mapping.select_prev_item(),
            ['<C-Space>'] = cmp.mapping.complete(),
            ['<C-e>'] = cmp.mapping.abort(),
            ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
        },
        formatting = {
            format = lspkind.cmp_format({
                mode = "symbol_text",
                menu = ({
                    buffer = " [Buffer]",
                    nvim_lsp = " [LSP]",
                    luasnip = " [LuaSnip]",
                    nvim_lua = " [Lua]",
                    latex_symbols = " [Latex]",
                })
            }),
        },

        -- 
        ['<CR>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                if luasnip.expandable() then
                    luasnip.expand()
                else
                    cmp.confirm({
                        select = true,
                    })
                end
            else
                fallback()
            end
        end),

        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            elseif luasnip.locally_jumpable(1) then
                luasnip.jump(1)
            else
                fallback()
            end
        end, { "i", "s" }),

        ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            elseif luasnip.locally_jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { "i", "s" }),

        -- 
        snippet = {
            -- REQUIRED - you must specify a snippet engine
            expand = function(args)
                -- For `ultisnips` users.
                vim.fn["UltiSnips#Anon"](args.body) 
            end,
        },
        window = {
            completion = cmp.config.window.bordered(),
            documentation = cmp.config.window.bordered(),
        },
        sources = cmp.config.sources({
            { name = 'ultisnips' }, -- For ultisnips users.
            { name = 'nvim_lsp' },
            { name = 'treesitter' }
        }, {
                { name = 'buffer' },
            })
    })

    -- enable autopairs
    -- cmp.event:on( 'confirm_done', cmp_autopairs.on_confirm_done({  map_char = { tex = '' } }))
    -- Setup lspconfig.
    -- local capabilities = require('cmp_nvim_lsp').update_capabilities(vim.lsp.protocol.make_client_capabilities())
    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    local function buf_set_keymap(...) vim.api.nvim_buf_set_keymap(bufnr, ...) end
    local function buf_set_option(...) vim.api.nvim_buf_set_option(bufnr, ...) end

    buf_set_option('omnifunc', 'v:lua.vim.lsp.omnifunc')

    -- Mappings
    local opts = { noremap=true, silent=true }
    buf_set_keymap('n', 'gD', '<Cmd>lua vim.lsp.buf.declaration()<CR>', opts)
    buf_set_keymap('n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
    buf_set_keymap('n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
    buf_set_keymap('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
    buf_set_keymap('n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
    buf_set_keymap('n', '<space>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
    buf_set_keymap('n', '<space>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
    buf_set_keymap('n', '<space>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
    buf_set_keymap('n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
    buf_set_keymap('n', '<space>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
    buf_set_keymap('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)

    -- vim-lsp Diagnostics
    buf_set_keymap('n', '<space>e', '<cmd>lua vim.diagnostic.open_float()<CR>', opts)
    buf_set_keymap('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>', opts)
    buf_set_keymap('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>', opts)
    buf_set_keymap('n', '<space>q', '<cmd>lua vim.lsp.diagnostic.setloclist()<CR>', opts)

    -- Set some keybinds conditional on server capabilities
    if client.server_capabilities.document_formatting then
        buf_set_keymap("n", "<space>f", "<cmd>lua vim.lsp.buf.formatting()<CR>", opts)
    elseif client.server_capabilities.document_range_formatting then
        buf_set_keymap("n", "<space>f", "<cmd>lua vim.lsp.buf.formatting()<CR>", opts)
    end

    -- Set autocommands conditional on server_capabilities
    -- Highlights identifier under cursor
    --  vim.api.nvim_exec([[
    --      hi LspReferenceRead cterm=bold ctermbg=red guibg=LightYellow
    --      hi LspReferenceText cterm=bold ctermbg=red guibg=LightYellow
    --      hi LspReferenceWrite cterm=bold ctermbg=red guibg=LightYellow
    --      augroup lsp_document_highlight
    --      autocmd! * <buffer>
    --      autocmd CursorHold <buffer> lua vim.lsp.buf.document_highlight()
    --      autocmd CursorMoved <buffer> lua vim.lsp.buf.clear_references()
    --      augroup END
    --      ]], false)

    -- Diagnostic Settings
    vim.lsp.handlers["textDocument/publishDiagnostics"] = vim.lsp.with(
        vim.lsp.diagnostic.on_publish_diagnostics, {
            virtual_text = false
        }
    )

end

-- enable Signature as you type
local signaturehint = require'lsp_signature'
signaturehint.setup({
    floating_window = true
})

-- Load LSP Server
local golang = require('lsp-conf/go').init(on_attach, caps)
local php = require('lsp-conf/php').init(on_attach)
local html = require('lsp-conf/html').init(on_attach)
local ts = require('lsp-conf/ts').init(on_attach)
local ansible = require('lsp-conf/ansible').init(on_attach)
local yml = require('lsp-conf/yml').init(on_attach)
local ccls = require('lsp-conf/ccls').init(on_attach)
local css = require('lsp-conf/css').init(on_attach)
