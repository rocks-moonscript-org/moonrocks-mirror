rockspec_format = "3.1"
package = "lze"
version = "0.13.1-1"

description = {
	summary = "A lazy-loading library for neovim, inspired by, but different from, nvim-neorocks/lz.n",
	detailed = [[
It is intended to be used
- by users of plugin managers that don't provide a convenient API for lazy-loading.
- by plugin managers, to provide a convenient API for lazy-loading.]],
	license = "GPL-2+",
	homepage = "https://github.com/BirdeeHub/lze",
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/BirdeeHub/lze/archive/v0.13.1.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
	},
}
