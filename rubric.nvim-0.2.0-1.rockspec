rockspec_format = "3.1"
package = "rubric.nvim"
version = "0.2.0-1"

description = {
	summary = "Render Markdown in Neovim, in place: the most complete Markdown support, with Mermaid diagrams, syntax-highlighted code blocks and more.",
	detailed = [[
rubric.nvim renders Markdown in the buffer you edit, not in a preview beside it. It only draws over the text and never changes it, and the line under the cursor shows its source.

Features:
- Rendering in place: headings, lists, checkboxes, block quotes, callouts, tables, code blocks, emphasis, links and images.
- Mermaid diagrams: flowcharts, sequence, class, state and ER diagrams, gantt and pie charts, mindmaps and every other type of Mermaid, drawn as text by mermaid-text.lua, with no external tool and no image protocol.
- Lists and checkboxes: toggle a checkbox with a key; Enter, o and O continue a list and keep its numbers right.
- Tables: borders and aligned columns, Tab to move between the cells, and the source aligned when you leave Insert mode.
- Plain Unicode glyphs by default, Nerd Font icons with one option.

Requirements: Neovim 0.11 or later, and mermaid-text.lua, which is installed with this rock. No setup() call needed.

Install with rocks.nvim: :Rocks install rubric.nvim
Then open a Markdown file, and see :help rubric.

Documentation: https://ksysoev.github.io/rubric.nvim/
Source and issues: https://github.com/ksysoev/rubric.nvim]],
	license = "MIT",
	homepage = "https://ksysoev.github.io/rubric.nvim/",
	issues_url = "https://github.com/ksysoev/rubric.nvim/issues",
	maintainer = "Kirill Sysoev <k.sysoev@me.com>",
	labels = {
		"neovim",
		"markdown",
		"mermaid",
	},
}

dependencies = {
	"lua>=5.1",
	"mermaid-text.lua>=0.1.0",
}

source = {
	url = "https://github.com/ksysoev/rubric.nvim/archive/v0.2.0.zip",
}

build = {
	type = "builtin",
	copy_directories = {
		"doc",
		"plugin",
		"queries",
	},
}
