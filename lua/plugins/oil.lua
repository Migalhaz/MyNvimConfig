return{
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("oil").setup({
            default_file_explorer = true,
            view_options = {
                show_hidden = true,
            },
            float = {
                padding = 2,
                max_width = 120,
                max_height = 0,
                border = "rounded",
                win_options = {
                    winblend = 0,
                },
            },
            preview = {
                update_on_cursor_moved = true,
                border = "rounded",
                win_options = {
                    winblend = 0,
                },
            },

            keymaps = {
                ["<C-p>"] = "actions.preview",
                ["<Esc>"] = "actions.close"
            },
        })

    end,
    keys = {
        { "-", function()
            require("oil").toggle_float()
            vim.defer_fn(function()
                pcall(function()
                    if not(require("oil").get_cursor_entry() == nil) then
                        require("oil").open_preview()
                    end
                end)
            end, 30)
        end, desc = "Abrir diretório pai" },
    }
}
