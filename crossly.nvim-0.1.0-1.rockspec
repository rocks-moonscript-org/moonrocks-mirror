rockspec_format = "3.1"
package = "crossly.nvim"
version = "0.1.0-1"

description = {
	summary = "Crossly automation recipes in Neovim (schemas for jsonls, did-you-mean fixes, docs, snippets)",
	license = "MIT",
	homepage = "https://crossly.net/docs/api-automation",
	labels = {
		"neovim",
		"crossly",
		"json-schema",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/crossly-dev/crossly.nvim/archive/v0.1.0.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
		"schemas",
		"snippets",
	},
}
