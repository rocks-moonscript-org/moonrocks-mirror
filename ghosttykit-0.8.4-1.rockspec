rockspec_format = "3.1"
package = "ghosttykit"
version = "0.8.4-1"

description = {
	summary = "Lua SDK for GhosttyKit daemon clients",
	license = "MIT",
	homepage = "https://github.com/thurstonsand/ghosttykit",
	labels = {
		"ghostty",
		"ghosttykit",
	},
}

dependencies = {
	"lua>=5.1",
	"dkjson>=2.8",
	"luv>=1.51.0",
}

source = {
	url = "https://github.com/thurstonsand/ghosttykit.lua/archive/v0.8.4.zip",
}

build = {
	type = "builtin",
}
