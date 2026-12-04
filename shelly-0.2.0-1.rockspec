rockspec_format = "3.1"
package = "shelly"
version = "0.2.0-1"

description = {
	summary = "Build pipelines and run commands using native Lua syntax.",
	license = "MIT",
	homepage = "https://github.com/BirdeeHub/shelly",
}

dependencies = {
	"lua>=5.1",
}

source = {
	url = "https://github.com/BirdeeHub/shelly/archive/v0.2.0.zip",
}

build = {
	type = "builtin",
}
