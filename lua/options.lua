local opt = vim.opt

opt.number = true
opt.relativenumber = false
opt.cursorline = true

opt.clipboard = "unnamedplus"
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.wrap = false
opt.linebreak = true
opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true

opt.splitbelow = true
opt.splitright = true

vim.opt.spell = false
vim.opt.spelllang = { 'pt_br', 'en_us' }

vim.opt.scrolloff = 8

vim.diagnostic.config({
    float = {
        border = "rounded",
        source = "always",
        prefix = " ",
    },
})

vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function ()
        local bufs = vim.api.nvim_list_bufs()
        if #bufs > 1 then
            for _, buf in ipairs(bufs) do
                if vim.api.nvim_buf_get_name(buf) == "" and
                    vim.api.nvim_buf_get_option(buf, "buftype") == "" and
                    not vim.api.nvim_buf_get_option(buf, "modified") then
                    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
                    if #lines == 1 and lines[1] == "" then
                        vim.api.nvim_buf_delete(buf, {})
                    end
                end
            end
        end
    end
})
