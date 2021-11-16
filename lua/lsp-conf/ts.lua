--
-- https://www.reddit.com/r/neovim/comments/le1duu/nvim_lsp_and_typescript_eslint_and_prettier/
--

local lspconfig = require "lspconfig"

ts = {}

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

ts.init = function(on_attach)
    lspconfig.tsserver.setup{
        on_attach=on_attach,
        capabilities = capabilities,
        init_options = {usePlaceholders = true}
    }
--    lspconfig.diagnosticls.setup {
--        filetypes = {"javascript", "javascriptreact", "typescript", "typescriptreact", "css"},
--        init_options = {
--            filetypes = {
--                javascript = "eslint",
--                typescript = "eslint",
--                javascriptreact = "eslint",
--                typescriptreact = "eslint"
--            },
--            linters = {
--                eslint = {
--                    sourceName = "eslint",
--                    command = "./node_modules/.bin/eslint",
--                    rootPatterns = {
--                        ".eslitrc.js",
--                        "package.json"
--                    },
--                    debounce = 100,
--                    args = {
--                        "--cache",
--                        "--stdin",
--                        "--stdin-filename",
--                        "%filepath",
--                        "--format",
--                        "json"
--                    },
--                    parseJson = {
--                        errorsRoot = "[0].messages",
--                        line = "line",
--                        column = "column",
--                        endLine = "endLine",
--                        endColumn = "endColumn",
--                        message = "${message} [${ruleId}]",
--                        security = "severity"
--                    },
--                    securities = {
--                        [2] = "error",
--                        [1] = "warning"
--                    }
--                }
--            }
--        }
--    }
end

require("formatter").setup(
    {
        logging = true,
        filetype = {
            typescriptreact = {
                -- prettier
                function()
                    return {
                        exe = "prettier",
                        args = {"--stdin-filepath", vim.api.nvim_buf_get_name(0)},
                        stdin = true
                    }
                end
            },
            typescript = {
                -- prettier
                function()
                    return {
                        exe = "prettier",
                        args = {"--stdin-filepath", vim.api.nvim_buf_get_name(0)},
                        stdin = true
                    }
                end
                -- linter
                -- function()
                --   return {
                --     exe = "eslint",
                --     args = {
                --       "--stdin-filename",
                --       vim.api.nvim_buf_get_name(0),
                --       "--fix",
                --       "--cache"
                --     },
                --     stdin = false
                --   }
                -- end
            },
            javascript = {
                -- prettier
                function()
                    return {
                        exe = "prettier",
                        args = {"--stdin-filepath", vim.api.nvim_buf_get_name(0)},
                        stdin = true
                    }
                end
            },
            javascriptreact = {
                -- prettier
                function()
                    return {
                        exe = "prettier",
                        args = {"--stdin-filepath", vim.api.nvim_buf_get_name(0)},
                        stdin = true
                    }
                end
            },
            json = {
                -- prettier
                function()
                    return {
                        exe = "prettier",
                        args = {"--stdin-filepath", vim.api.nvim_buf_get_name(0)},
                        stdin = true
                    }
                end
            },
            lua = {
                -- luafmt
                function()
                    return {
                        exe = "luafmt",
                        args = {"--indent-count", 2, "--stdin"},
                        stdin = true
                    }
                end
            }
        }
    }
)

return ts
