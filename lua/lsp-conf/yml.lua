local lspconfig = require "lspconfig"

yml = {}

yml.init = function(on_attach)
    lspconfig.yamlls.setup{
        on_attach=on_attach
    }
end

return yml
