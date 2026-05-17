vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = "Mostrar Diagnóstico" })
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = "Erro Anterior" })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = "Próximo Erro" })

vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = "Desce meia página e centraliza" })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = "Sobe meia página e centraliza" })

vim.keymap.set('n', '<C-n>', '<cmd>set relativenumber!<CR>', { noremap = true, silent = true, desc = "Alternar números relativos" })

vim.api.nvim_create_autocmd("CmdwinEnter", {
    callback = function(args)

        local cmd_type = args.match
        vim.cmd("quit")

        vim.schedule(function()
            if cmd_type == ':' then
                require('telescope.builtin').command_history()
            elseif cmd_type == '/' or cmd_type == '?' then
                require('telescope.builtin').search_history()
            end
        end)
    end
})
