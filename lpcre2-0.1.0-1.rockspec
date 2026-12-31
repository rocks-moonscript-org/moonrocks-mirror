rockspec_format = "3.1"
package = "lpcre2"
version = "0.1.0-1"

description = {
	summary = "A simple lightweight wrapper around pcre2's 8-bit API",
	detailed = [[
For the most part, this is an as-simple-as-possible wrapper around pcre2. It
builds it in statically itself, so it never depends on an external one, and
provides exactly the functionality it should.

This is still in development. It should work fine on most unix platforms, but
Windows is not yet supported.
]],
	license = "MPL-2.0",
	homepage = "https://forge.axfive.net/Taylor/lpcre2",
	issues_url = "https://forge.axfive.net/Taylor/lpcre2/issues",
	maintainer = "Taylor Richberger <taylor@axfive.net>",
	labels = {
		"regex",
		"text",
	},
}

dependencies = {
	"lua>=5.4",
}

source = {
	url = "git+https://forge.axfive.net/Taylor/lpcre2.git",
	tag = "v0.1.1",
}

build = {
	type = "cmake",
	install = {
		lua = {
			lpcre2 = "lua/lpcre2.lua",
		},
		lib = {
			["lpcre2.native"] = "./build/lib/native.so",
		},
	},
}
