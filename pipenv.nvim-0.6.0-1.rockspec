rockspec_format = "3.1"
package = "pipenv.nvim"
version = "0.6.0-1"

description = {
	summary = "Asynchronous Pipenv management from within Neovim.",
	detailed = "Manage Pipenv from within Neovim.",
	license = "GPLv2",
	homepage = "https://luarocks.org/modules/drkjeff16/pipenv.nvim",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua>=5.1",
	"job.nvim>=1.0.0, <2.0.0",
	"spinner.nvim>=1.0.0, <2.0.0",
}

source = {
	url = "https://github.com/DrKJeff16/pipenv.nvim/archive/646e33b81967e9cb8a9563887af42994c13f8361.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
