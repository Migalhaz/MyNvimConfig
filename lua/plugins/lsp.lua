return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
    },

    config = function()
        require("mason").setup()

        require("mason-lspconfig").setup({
            ensure_installed = {
                "clangd",
                "omnisharp",
                "lua_ls",
                "pyright",
                "rust_analyzer",
                "html",
                "cssls",
                "ts_ls",
                "jdtls",
            },
        })

        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        local server = { "clangd", "omnisharp", "pyright", "rust_analyzer", "html", "cssls", "ts_ls", "jdtls"}
        for _, lsp in ipairs(server) do
            vim.lsp.config(lsp, { capabilities = capabilities })
            vim.lsp.enable(lsp)
        end

        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            settings = {
                Lua = {
                    diagnostics = { globals = { "vim" } },

                },
            },
        })
        vim.lsp.enable("lua_ls")
    end,
}

