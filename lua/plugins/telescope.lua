return {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup({
            defaults = {
                prompt_prefix = "  ",
                selection_caret = "   ",
                path_display = { "smart" },
            },
        })
        telescope.load_extension("fzf")
    end,
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Encontrar Arquivos (Find File)" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Procurar Texto (Live Grep)" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buscar em Buffers" },
        { "<leader>th", "<cmd>Telescope colorscheme enable_preview=true<cr>", desc = "Trocar Tema"},
        { "<leader>fr", "<cmd>Telescope lsp_references<cr>", desc = "Buscar Referências"},
    },
}
