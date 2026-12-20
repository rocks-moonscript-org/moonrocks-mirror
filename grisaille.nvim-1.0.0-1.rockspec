rockspec_format = "3.1"
package = "grisaille.nvim"
version = "1.0.0-1"

description = {
	summary = "A live review split showing the baseline with unchanged regions dimmed",
	license = "EUPL-1.2",
	maintainer = "mrcjkb",
	labels = {
		"neovim",
		"nvim",
		"plugin",
		"diff",
		"review",
		"jj",
		"jujutsu",
	},
}

dependencies = {
	"lua==5.1",
}

source = {
	url = "https://tangled.org/mrcjkb.tngl.sh/grisaille.nvim/archive/v1.0.0.tar.gz",
}

build = {
	type = "builtin",
}
