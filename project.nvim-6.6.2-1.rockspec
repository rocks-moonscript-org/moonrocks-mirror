rockspec_format = "3.1"
package = "project.nvim"
version = "6.6.2-1"

description = {
	summary = "Actively maintained fork of ahmedkhalf/project.nvim. Detects and chdirs to the project root, with its own UI, provides lualine component, supports oil.nvim, includes pickers for telescope, snacks, fzf-lua, and picker.nvim.",
	detailed = [[
A Neovim plugin written in Lua that, under configurable conditions, automatically sets
the user's cwd to the current project root and provides project management.]],
	license = "GPLv2",
	homepage = "https://luarocks.org/modules/drkjeff16/project.nvim",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/DrKJeff16/project.nvim/archive/a9544da01456eb0e1230eb41075dc062666c6497.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
