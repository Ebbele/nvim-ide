--Enable (broadcasting) snippet capability for completion
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

local lspconfig = require "lspconfig"

htmllsp = {}

htmllsp.init = function(on_attach)
    lspconfig.html.setup{
        capabilities = capabilities,
        filetypes={"html","phtml"},
        on_attach=on_attach
    }
end

return htmllsp
