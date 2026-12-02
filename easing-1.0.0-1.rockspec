package = "easing"
version = "1.0.0-1"

source = {
	url = "https://bruvoserver.tailc7a41c.ts.net/v1/packages/easing-1.0.0.tar.gz",
	dir = "easing-1.0.0",
}

description = {
	summary = "Single-file easing library for Roblox UI tweens and camera work.",
	detailed = "Single-file easing library for Roblox UI tweens and camera work.",
	homepage = "https://github.com/bruvo/icarus-luau",
	license = "MIT",
}

dependencies = {
	"lua >= 5.1",
}

build = {
	type = "builtin",
	modules = {
		["easing"] = "src/easing.lua",
	},
}
