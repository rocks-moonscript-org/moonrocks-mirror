rockspec_format = "3.1"
package = "texrocks"
version = "0.3.21-1"

description = {
	summary = "A minimal (La)TeX distribution powered by LuaTeX and Lux. (Windows support is WIP!!!)",
	license = "GPL-3.0",
	homepage = "https://texrocks.readthedocs.io/",
	labels = {
		"latex",
		"lualatex",
		"luatex",
		"tex",
		"texinfo",
	},
}

dependencies = {
	"lua>=5.1",
	"prompt-style>=0.1.3",
	"argparse>=0.7.0, <0.8.0",
	"luahbtex==1.27.12",
	"datafile>=0.11.0, <0.12.0",
	"lua-cjson>=2.0.0, <3.0.0",
}

source = {
	url = "https://github.com/ustctug/texrocks/archive/0.3.21.zip",
}

deploy = {
	wrap_bin_scripts = false,
}

build = {
	type = "builtin",
	install = {
		conf = {
			["aliases.json"] = "etc/conf/aliases.json",
			["pdftex.map"] = "etc/conf/pdftex.map",
			["texmf.cnf"] = "etc/conf/texmf.cnf",
			["formats.json"] = "etc/conf/formats.json",
		},
	},
}
