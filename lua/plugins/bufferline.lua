return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	event = "VeryLazy",
	config = function()
		require("bufferline").setup({
			options={
				show_buffer_close_icons = true,
				show_close_icon = true,
				always_show_bufferline = false,
			}
		})
	end,
	keys = {
		{ "<S-h>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Aba anterior" },
		{ "<S-l>", "<Cmd>BufferLineCycleNext<CR>", desc = "Próxima aba"  },
	}
}
