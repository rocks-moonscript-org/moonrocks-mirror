rockspec_format = "3.1"
package = "git2.nvim"
version = "0.0.20-1"

description = {
	summary = "Use luagit2 to realize a :Git in neovim",
	license = "GPL-3.0",
	homepage = "https://luarocks.org/modules/Freed-Wu/git2.nvim",
	labels = {
		"fern-vim-plugin",
		"git",
		"libgit2",
		"lua",
		"neovim",
		"vim",
	},
}

dependencies = {
	"lua>=5.1",
	"mega.argparse",
	"vim",
	"luabitop",
	"yaml",
	"lua-git2-temp",
}

source = {
	url = "https://github.com/Freed-Wu/git2.nvim/archive/0.0.20.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"autoload",
		"plugin",
	},
}
