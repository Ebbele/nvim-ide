local lspconfig = require "lspconfig"

ts = {}

ts.init = function(on_attach)
    lspconfig.tsserver.setup{
        on_attach=on_attach
    }
end

return ts
