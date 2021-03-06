local lspconfig = require "lspconfig"

phplsp = {}

phplsp.init = function(on_attach)
    lspconfig.intelephense.setup{
        on_attach=on_attach
    }
end

return phplsp
