rockspec_format = "3.1"
package = "dataview"
version = "1.0.0-1"

description = {
	summary = "A lua library around bytesview objects giving functionality like JavaScript's DataView.",
	detailed = [[
Utility type similar to JavaScript's DataView
]],
	license = "MPL-2.0",
	maintainer = "Taylor Richberger <taylor@axfive.net",
	labels = {
		"bytesview",
		"api",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "git+https://forge.axfive.net/Taylor/dataview.git",
	tag = "v1.0.0",
}

build = {
	type = "builtin",
	modules = {
		dataview = {
			sources = {
				"src/dataview.c",
				"src/lua_dataview.c",
				"bytesview/src/bytesview.c",
			},
			libraries = {},
			defines = {
				"BYTESVIEW_STATIC",
				"DATAVIEW_BUILD",
			},
			incdirs = {
				"include",
				"bytesview/include",
			},
			libdirs = {},
		},
		["dataview.d"] = "lua/dataview.d.lua",
	},
}
