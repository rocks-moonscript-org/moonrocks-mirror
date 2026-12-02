rockspec_format = "3.1"
package = "render-markdown.nvim"
version = "8.15.0-1"

description = {
	summary = "Improve viewing Markdown in Neovim",
	license = "MIT",
	homepage = "https://github.com/MeanderingProgrammer/render-markdown.nvim",
	labels = {
		"lua",
		"markdown",
		"neovim",
		"neovim-plugin",
		"nvim",
		"nvim-plugin",
	},
}

dependencies = {
	"lua>=5.1",
	"tree-sitter-markdown>=0.0.53, <0.0.54",
	"nvim-web-devicons>=0.100.0, <0.101.0",
	"tree-sitter-latex>=0.0.42, <0.0.43",
}

source = {
	url = "https://github.com/MeanderingProgrammer/render-markdown.nvim/archive/d0eec75532054052517b493f70d9e804fb40a35c.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
