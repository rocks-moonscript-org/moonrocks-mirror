rockspec_format = "3.1"
package = "perforated.nvim"
version = "1.0.1-1"

description = {
	summary = "Perforce (Helix Core) for Neovim: the P4V workflow in your editor",
	detailed = [[
Check-out on edit, gutter signs, a P4V-style client view, diff tabs, annotate,
time-lapse, and shelve / submit / sync / resolve. Pure Lua, asynchronous, no
dependencies beyond the p4 command-line client.]],
	license = "MIT",
	homepage = "https://github.com/gautambatra/perforated.nvim/blob/main/docs/user_guide.md",
	labels = {
		"neovim",
		"perforce",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/gautambatra/perforated.nvim/archive/v1.0.1.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
