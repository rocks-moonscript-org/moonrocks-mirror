rockspec_format = "3.1"
package = "nvim-web-devicons"
version = "0.101.1-1"

description = {
	summary = "Nerd Font icons for neovim",
	detailed = [[
Coloured Nerd Font file icons for neovim.
Dark and light background variants.
https://www.nerdfonts.com/]],
	license = "MIT",
	homepage = "https://github.com/nvim-tree/nvim-web-devicons",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/nvim-tree/nvim-web-devicons/archive/v0.101.1.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"plugin",
	},
}
