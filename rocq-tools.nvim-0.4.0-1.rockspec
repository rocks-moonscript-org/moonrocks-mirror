rockspec_format = "3.0"
package = "rocq-tools.nvim"
version = "0.4.0-1"

description = {
	summary = "\240\159\144\147 Supercharge your Rocq experience in Neovim. Goals panel, stepping, queries, builds and tests on top of vsrocqtop.",
	license = "MIT",
	labels = {
		"neovim",
		"nvim",
		"plugin",
		"rocq",
		"coq",
		"proof-assistant",
		"lsp",
		"vsrocq",
	},
}

dependencies = {
	"lua==5.1",
}

source = {
	url = "https://github.com/Daniel-Brai/rocq-tools.nvim/archive/refs/tags/v0.4.0.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"ftplugin",
		"plugin",
		"syntax",
	},
}
