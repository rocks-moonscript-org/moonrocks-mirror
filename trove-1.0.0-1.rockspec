package = "trove"
version = "1.0.0-1"

source = {
	url = "https://bruvoserver.tailc7a41c.ts.net/v1/packages/trove-1.0.0.tar.gz",
	dir = "trove-1.0.0",
}

description = {
	summary = "Lifecycle container for Studio-era cleanup: add, clean, destroy.",
	detailed = "Lifecycle container for Studio-era cleanup: add, clean, destroy.",
	homepage = "https://github.com/bruvo/icarus-luau",
	license = "MIT",
}

dependencies = {
	"lua >= 5.1",
}

build = {
	type = "builtin",
	modules = {
		["trove"] = "src/trove.lua",
	},
}
