rockspec_format = "3.1"
package = "nvim-tree.lua"
version = "1.20.1-1"

description = {
	summary = "A File Explorer For Neovim",
	detailed = [[
Automatic updates
File type icons
Git integration
Diagnostics integration - LSP and COC
(Live) filtering
Cut, copy, paste, rename, delete, create etc.
Highly customisable
Rich API]],
	license = "GPL-3.0",
	homepage = "https://github.com/nvim-tree/nvim-tree.lua",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua>=5.1",
	"nvim-web-devicons>=0.101.0, <0.102.0",
}

source = {
	url = "https://github.com/nvim-tree/nvim-tree.lua/archive/v1.20.1.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
