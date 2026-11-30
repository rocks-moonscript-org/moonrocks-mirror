rockspec_format = "3.1"
package = "piper"
version = "0.1.1-1"

description = {
	summary = "A composable, extensible pipeline builder for Lua. Make pipelines of anything!",
	license = "MIT",
	homepage = "https://github.com/BirdeeHub/shelly",
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/BirdeeHub/shelly/archive/v0.1.1.zip",
}

build = {
	type = "none",
	install = {
		lua = {
			piper = "lua/piper.lua",
		},
	},
}
