return { {
    'stevearc/conform.nvim',
    opts = {},
    config = function()
        local conform = require("conform")
        conform.setup({
            formatters_by_ft = {
                vue = { "prettier" },
                typescript = { "prettier" },
                javascript = { "prettier", },
                json = { "prettier", },
                typescriptreact = { "prettier", },
                javascriptreact = { "prettier", },
                terraform = { "tofu_fmt" },
                ["terraform-vars"] = { "tofu_fmt" },
                opentofu = { "tofu_fmt" },
                ["opentofu-vars"] = { "tofu_fmt" },
            },
        })
    end
} }
