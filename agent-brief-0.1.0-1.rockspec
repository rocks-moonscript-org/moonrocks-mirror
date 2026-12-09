rockspec_format = "3.0"
package = "agent-brief"
version = "0.1.0-1"
source = {
   url = "git+https://github.com/attila-albert/agent-brief.git",
   tag = "v0.1.3",
}
description = {
   summary = "Write and check a six-line project brief before handing a task to an AI coding agent.",
   detailed = [[
A tiny, dependency-free helper for writing a six-line project brief (For, Job,
Done when, Out of scope, Stack, Report) before you hand a task to an AI coding
agent such as Claude Code, Codex, Gemini CLI or a local model. check() returns
plain-language problems; render() returns Markdown to paste into the agent's chat.
Made by the team behind Ninja Builder (https://ninjabuilder.app).
]],
   homepage = "https://ninjabuilder.app",
   issues_url = "https://github.com/attila-albert/agent-brief/issues",
   license = "MIT",
   maintainer = "Ninja Builder Team",
   labels = { "ai", "agents", "prompt", "markdown" },
}
dependencies = { "lua >= 5.1" }
build = {
   type = "builtin",
   modules = { agent_brief = "lua/agent_brief.lua" },
}
