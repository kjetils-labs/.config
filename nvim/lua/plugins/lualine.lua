return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local function recording()
			local reg = vim.fn.reg_recording()
			return reg ~= "" and ("recording @" .. reg) or ""
		end

		require("lualine").setup({
			options = {
				theme = "codedark",
			},
			sections = {
				lualine_a = {
					{
						"filename",
						path = 3,
					},
				},
				lualine_x = {
					{ recording, color = { fg = "#1e1e1e", bg = "#e06c75", gui = "bold" } },
					"encoding",
					"fileformat",
					"filetype",
				},
			},
		})

		-- lualine doesn't redraw by itself when recording starts/stops
		vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
			group = vim.api.nvim_create_augroup("lualine_recording", { clear = true }),
			callback = function()
				vim.schedule(function()
					require("lualine").refresh()
				end)
			end,
		})
	end,
}
