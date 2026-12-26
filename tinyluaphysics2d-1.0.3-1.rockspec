rockspec_format = "3.0"

package = "tinyluaphysics2d"
version = "1.0.3-1"

source = {
	url = "https://github.com/JagYayu/TinyLuaPhysics2D/archive/refs/tags/v1.0.3.tar.gz",
	dir = "TinyLuaPhysics2D-1.0.3",
}

description = {
	summary = "A tiny 2D physics engine: 100% Lua, single file, no dependencies. Designed to run in embedded/sandboxed environments.",
	detailed = [[
TinyLuaPhysics2D is a pure-Lua 2D physics engine distributed as a single file.
It provides static, kinematic and dynamic bodies; independent colliders and
trigger sensors with circle, rectangle and convex polygon shapes; layers and
hybrid bit/string masks; collision and trigger events; SAT collision detection;
persistent contact manifolds with warm starting; a fixed timestep; sleeping
islands; a hybrid broadphase combining a dynamic AABB tree with a spatial hash
(both configurable); exact continuous collision detection (CCD); versioned
world/registry serialization; forces, torques and impulses; distance/rope,
revolute/hinge, weld and prismatic joints with limits and motors; and optional
object-oriented wrappers.

It is designed to run in embedded and sandboxed environments: no global writes,
no external dependencies, and compatibility with Lua 5.1-5.5, LuaJIT 2.x, Luau
and the NecroDancer/WOS mod sandbox.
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


