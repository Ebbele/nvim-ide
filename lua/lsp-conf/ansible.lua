local lspconfig = require "lspconfig"

ansible = {}

ansible.init = function(on_attach)
    lspconfig.ansiblels.setup{
        on_attach=on_attach
    }
end

return ansible
