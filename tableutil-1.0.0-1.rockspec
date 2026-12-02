package = "tableutil"
version = "1.0.0-1"

source = {
	url = "https://bruvoserver.tailc7a41c.ts.net/v1/packages/tableutil-1.0.0.tar.gz",
	dir = "tableutil-1.0.0",
}

description = {
	summary = "Table helpers: map/filter/find/count, copies and a tiny serialiser.",
	detailed = "Table helpers: map/filter/find/count, copies and a tiny serialiser.",
	homepage = "https://github.com/bruvo/icarus-luau",
	license = "MIT",
}

dependencies = {
	"lua >= 5.1",
}

build = {
	type = "builtin",
	modules = {
		["tableutil"] = "src/tableutil.lua",
	},
}
