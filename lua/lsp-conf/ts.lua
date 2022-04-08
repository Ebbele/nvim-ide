local lspconfig = require "lspconfig"

ts = {}

ts.init = function(on_attach)
    lspconfig.tsserver.setup{
        on_attach=on_attach,
    --    init_options = {
    --        documentFormatting = true,
    --    },
    --    flags = {
    --        debounce_text_changes = 150,
    --    }
    }
end

return ts
