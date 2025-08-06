local lspconfig = require "lspconfig"

yml = {}

yml.init = function(on_attach)
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities.textDocument.documentHighlight = false

    lspconfig.yamlls.setup{
        on_attach=on_attach,
        capabilities = capabilities
    }
end

return yml
