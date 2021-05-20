local lspconfig = require "lspconfig"

css = {}

css.init = function(on_attach)
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities.textDocument.completion.completionItem.snippetSupport = true

    lspconfig.cssls.setup {
        capabilities = capabilities,
    }
end 

return css
