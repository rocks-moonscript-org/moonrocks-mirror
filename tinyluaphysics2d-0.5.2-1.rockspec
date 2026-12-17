rockspec_format = "3.0"

package = "tinyluaphysics2d"
version = "0.5.2-1"

source = {
	url = "https://github.com/JagYayu/TinyLuaPhysics2D/archive/refs/tags/v0.5.2.tar.gz",
	dir = "TinyLuaPhysics2D-0.5.2",
}

description = {
	summary = "A tiny 2D physics engine: 100% Lua, single file, no dependencies. Designed to run in embedded/sandboxed environments.",
	detailed = [[
TinyLuaPhysics2D is a pure-Lua 2D physics engine distributed as a single file.
It provides static, kinematic and dynamic bodies; circle, rectangle and convex
polygon shapes; SAT collision detection; persistent contact manifolds with warm
starting; a fixed timestep; sleeping islands; a spatial hash and dynamic AABB
tree; serialization; and an optional object-oriented wrapper.

It is designed to run in embedded and sandboxed environments: no global writes,
no external dependencies, and compatibility with Lua 5.1-5.5, LuaJIT 2.x and
the NecroDancer/WOS mod sandbox.
]],
	homepage = "https://github.com/JagYayu/TinyLuaPhysics2D",
	issues_url = "https://github.com/JagYayu/TinyLuaPhysics2D/issues",
	license = "WTFPL",
	maintainer = "JagYayu <1516249885@qq.com>",
}

dependencies = {
	"lua >= 5.1",
}

build = {
	type = "builtin",
	modules = {
		TinyLuaPhysics2D = "dist/TinyLuaPhysics2D.lua",
	},
}
