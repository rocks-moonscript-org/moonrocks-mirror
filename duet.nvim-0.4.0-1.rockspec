rockspec_format = "3.1"
package = "duet.nvim"
version = "0.4.0-1"

description = {
	summary = "Pair with AI coding agents in Neovim: agent terminal, context sharing, file links, and revdiff-style diff & plan review that flows back to the agent.",
	license = "MIT",
	homepage = "https://github.com/ksysoev/duet.nvim",
	labels = {
		"neovim",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/ksysoev/duet.nvim/archive/v0.4.0.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
		"bridge",
	},
}
