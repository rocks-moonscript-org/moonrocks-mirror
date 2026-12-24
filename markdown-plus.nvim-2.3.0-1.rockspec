rockspec_format = "3.1"
package = "markdown-plus.nvim"
version = "2.3.0-1"

description = {
	summary = "Modern Markdown editing for Neovim",
	detailed = [[
A comprehensive Neovim plugin that provides modern markdown editing
capabilities, implementing features found in popular editors like Typora,
Mark Text, and Obsidian.
Features:
- Smart list management with auto-continuation and renumbering
- Text formatting (bold, italic, strikethrough, inline code)
- Header navigation and promotion/demotion
- Table of contents generation with GitHub-compatible slugs
- Link management and reference-style conversion
- Full <Plug> mapping support for customization
- vim.g configuration support for Vimscript compatibility
- Works with any filetype, not just markdown]],
	license = "MIT",
	homepage = "https://github.com/YousefHadder/markdown-plus.nvim",
	labels = {
		"neovim",
		"markdown",
		"editor",
		"productivity",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/YousefHadder/markdown-plus.nvim/archive/v2.3.0.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
	},
}
