rockspec_format = "3.0"
package = "mermaid-text.lua"
version = "0.1.0-1"

description = {
	summary = "Draw Mermaid diagrams as text, in pure Lua: the source of a diagram in, lines of box-drawing characters out.",
	detailed = [[
mermaid-text.lua draws Mermaid diagrams as text: the source of a diagram goes in, and lines of box-drawing characters come out. No browser, no Node.js, no external program.

Features:
- Flowcharts, sequence, ZenUML, state, class, entity relationship, requirement, swimlane, agentflow, C4, use case, architecture, block, treeView, Ishikawa (fishbone), packet and cynefin diagrams, mindmaps, kanban boards, git graphs, timelines, user journeys, JSON and YAML documents, event models, railroad diagrams, pie charts, gantt charts, quadrant charts, XY charts, radar charts, treemaps, Wardley maps, Venn diagrams and sankey diagrams.
- Rows as plain strings, and as runs marked node, text or edge for the host to color.

Requirements: Lua 5.1, LuaJIT or Lua 5.4. No dependencies.

Install: luarocks install mermaid-text.lua

Documentation and source: https://github.com/ksysoev/mermaid-text.lua
Issues: https://github.com/ksysoev/mermaid-text.lua/issues]],
	license = "MIT",
	homepage = "https://ksysoev.github.io/mermaid-text.lua/",
	issues_url = "https://github.com/ksysoev/mermaid-text.lua/issues",
	maintainer = "Kirill Sysoev <k.sysoev@me.com>",
	labels = {
		"mermaid",
		"diagram",
	},
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/ksysoev/mermaid-text.lua/archive/v0.1.0.zip",
}

build = {
	type = "builtin",
}
