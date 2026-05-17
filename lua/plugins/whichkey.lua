return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
        vim.o.timeout = true
        vim.o.timeoutlen = 100
    end,
    opts = {
        preset = "helix",
        win = {
            border = "rounded",
            padding = { 1, 2, 1, 2 },
            height = { max = math.huge },
        }
    },
    keys = {
        {"<leader>sp", "<cmd>set spell!<cr>", desc = "Alternar Corretor"},
        {"<leader>sw", "<cmd>set wrap!<cr>", desc = "Switch Break Line"},
    }
}
