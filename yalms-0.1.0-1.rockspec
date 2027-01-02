rockspec_format = "3.1"
package = "yalms"
version = "0.1.0-1"

description = {
	summary = "Yet Another Set of Lua Modules",
	license = "GPL-3.0",
	maintainer = "Ahmad Raza",
	labels = {
		"cr",
		"env",
		"exec",
		"fs",
		"json",
		"str",
		"tbl",
		"time",
		"utils",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/ar-at-localhost/yalms/archive/refs/tags/v0.1.0.zip",
}

build = {
	type = "builtin",
	modules = {
		["yalms.cr.exec"] = "lua/yalms/cr/exec.lua",
		["yalms.cr.cr"] = "lua/yalms/cr/cr.lua",
		["yalms.events.emitter"] = "lua/yalms/events/emitter.lua",
		["yalms.json"] = "lua/yalms/json.lua",
		["yalms.exec"] = "lua/yalms/exec.lua",
		["yalms.str"] = "lua/yalms/str.lua",
		yalms = "lua/yalms/init.lua",
		["yalms.env"] = "lua/yalms/env.lua",
		["yalms.cr"] = "lua/yalms/cr/init.lua",
		["yalms.fs_watch"] = "lua/yalms/fs_watch.lua",
		["yalms.fs"] = "lua/yalms/fs.lua",
		["yalms.tbl"] = "lua/yalms/tbl.lua",
		["yalms.time"] = "lua/yalms/time.lua",
		["yalms.events"] = "lua/yalms/events/init.lua",
		["yalms.cr.fs"] = "lua/yalms/cr/fs.lua",
	},
}
