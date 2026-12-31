rockspec_format = "3.0"
package = "lua-acp-client"
version = "0.1.0-1"
source = {
	url = "https://github.com/Evermind-sh/lua-acp-client/releases/download/v0.1.0/lua-acp-client-0.1.0.tar.gz",
	md5 = "96ade122aeadafb1de59a8edf7fcbb4f",
	dir = "lua-acp-client-0.1.0",
}
description = {
	summary = "An Agent Client Protocol (ACP) client for LuaJIT",
	detailed = [[
Starts a coding agent that speaks the Agent Client Protocol over stdio, sets up sessions, sends prompts and
streams the replies, and answers the agent's permission requests and MCP-over-ACP tool calls from one event loop
the host drives. Pure LuaJIT: child processes through the FFI, no C to compile, no dependencies.
]],
	homepage = "https://github.com/Evermind-sh/lua-acp-client",
	issues_url = "https://github.com/Evermind-sh/lua-acp-client/issues",
	license = "MIT",
	labels = { "acp", "agent", "ai", "json-rpc", "mcp", "luajit", "teal" },
}
dependencies = { "lua >= 5.1" }
build = {
	type = "builtin",
	modules = {
		["acp.client"] = "lua/acp/client.lua",
		["acp"] = "lua/acp/init.lua",
		["acp.json"] = "lua/acp/json.lua",
		["acp.mcp"] = "lua/acp/mcp.lua",
		["acp.process"] = "lua/acp/process.lua",
		["acp.registry"] = "lua/acp/registry.lua",
		["acp.registry_data"] = "lua/acp/registry_data.lua",
		["acp.registry_installed"] = "lua/acp/registry_installed.lua",
		["acp.registry_types"] = "lua/acp/registry_types.lua",
		["acp.rpc"] = "lua/acp/rpc.lua",
	},
	install = {
		-- each module's Teal source beside its Lua, for Teal projects: the key's last part names no file, the
		-- source's own name is kept
		lua = {
			["acp.client_tl"] = "lua/acp/client.tl",
			["acp.init_tl"] = "lua/acp/init.tl",
			["acp.json_tl"] = "lua/acp/json.tl",
			["acp.mcp_tl"] = "lua/acp/mcp.tl",
			["acp.process_tl"] = "lua/acp/process.tl",
			["acp.registry_tl"] = "lua/acp/registry.tl",
			["acp.registry_data_tl"] = "lua/acp/registry_data.tl",
			["acp.registry_installed_tl"] = "lua/acp/registry_installed.tl",
			["acp.registry_types_tl"] = "lua/acp/registry_types.tl",
			["acp.rpc_tl"] = "lua/acp/rpc.tl",
		},
	},
	copy_directories = { "examples" },
}
