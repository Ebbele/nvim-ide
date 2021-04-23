local lspconfig = require "lspconfig"

phplsp = {}

phplsp.init = function(on_attach)
    lspconfig.intelephense.setup{
        cmd={"intelephense", "--stdio"},
        filetypes={ "php", "phtml"},
        on_attach=on_attach
    }
end

return phplsp
