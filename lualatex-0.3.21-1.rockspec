rockspec_format = "3.1"
package = "lualatex"
version = "0.3.21-1"

description = {
	summary = "lualatex for LaTeX",
	detailed = "See https://github.com/ustctug/texrocks",
	license = "GPL-3.0",
	homepage = "https://www.lualatex.org/",
	maintainer = "Wu",
	labels = {
		"texmf",
	},
}

dependencies = {
	"lua>=5.1",
	"latex-base>=2026.6.1",
	"tex-ini-files>=2026.3.27",
	"lm>=2.5",
	"lua-uni-algos>=0.5",
	"luaotfload>=3.29",
	"l3kernel==2026.9.9",
	"texrocks==0.3.21",
	"amsfonts>=3.4",
}

build_dependencies = {
	"latex-support==2026.6.1",
	"texrocks==0.3.21",
	"l3kernel==2026.9.9",
	"latex-fonts>=0.0.1",
	"amsfonts>=3.4",
	"latex-base==2026.6.1",
	"tex-ini-files==2026.3.27",
	"lua-uni-algos>=0.5",
}

source = {
	url = "https://github.com/ustctug/texrocks/archive/0.3.21.zip",
	dir = "texrocks-0.3.21/packages/lualatex",
}

deploy = {
	wrap_bin_scripts = false,
}

build = {
	type = "command",
	build_command = "bin/lualatex --ini --interaction=nonstopmode lualatex.ini",
	install = {
		conf = {
			["../web2c/luahbtex/lualatex.fmt"] = "lualatex.fmt",
		},
		bin = {
			lualatex = "bin/lualatex",
		},
	},
}
