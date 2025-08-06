local lspconfig = require "lspconfig"

cclsp = {}

cclsp.init = function(on_attach)
    lspconfig.ccls.setup {
        on_attach = on_attach;
        compilationDatabaseDirectory = "build";
        init_options = {
            index = {
                threads = 0;
            };
            clang = {
                excludeArgs = { "-frounding-math"} ;
            };
        }
    }
end

return cclsp

