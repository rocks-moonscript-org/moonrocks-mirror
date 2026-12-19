rockspec_format = "3.1"
package = "storm-mode.nvim"
version = "4.2.0-1"

description = {
	summary = "Neovim plugin for the language server in the Storm compiler",
	detailed = [[
Uses the language server in the Storm compiler for syntax highlighting,
indentation, completion, documentation and errors in all of Storm's
languages, and to evaluate, run and reload code in a running Storm.
See https://storm-lang.org/]],
	license = "BSD-2-Clause",
	homepage = "https://github.com/HoppenR/storm-mode.nvim",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua==5.1",
}

source = {
	url = "https://github.com/HoppenR/storm-mode.nvim/releases/download/v4.2.0/storm-mode.nvim-v4.2.0.zip",
	dir = "storm-mode.nvim",
}

build = {
	type = "builtin",
	copy_directories = {
		"plugin",
		"lsp",
		"ftplugin",
		"syntax",
		"doc",
	},
}
