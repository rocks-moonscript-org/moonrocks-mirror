rockspec_format = "3.0"
package = "java-tools.nvim"
version = "0.2.0-1"

description = {
	summary = "\226\152\149 A full Java and Spring Boot IDE in Neovim. jdtls, the Spring Boot server and our own tools, with no setup call.",
	license = "MIT",
	labels = {
		"neovim",
		"nvim",
		"plugin",
		"java",
		"spring-boot",
		"jpa",
		"maven",
		"gradle",
		"jdtls",
		"lsp",
	},
}

dependencies = {
	"lua==5.1",
}

source = {
	url = "https://github.com/Daniel-Brai/java-tools.nvim/archive/refs/tags/v0.2.0.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
