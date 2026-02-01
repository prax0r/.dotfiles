local function enable_transparancy()
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end
return {
    {
	"folke/tokyonight.nvim",
	config = function()
	    vim.cmd.colorscheme "tokyonight"
	    enable_transparancy()
	end
    },
    {
	"nvim-lualine/lualine.nvim",
	dependecies = {
	    "nvim-tree/nvim-web-devicon",
	},
	opts = {
	    theme = 'tokyonight',
	}
    },
}
