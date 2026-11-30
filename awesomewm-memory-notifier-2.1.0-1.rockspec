rockspec_format = "3.0"
package = "awesomewm-memory-notifier"
version = "2.1.0-1"
source = {
    url = "https://github.com/macunha1/awesomewm-memory-notifier/archive/refs/tags/v2.1.0.tar.gz",
    file = "awesomewm-memory-notifier-2.1.0.tar.gz",
    dir = "awesomewm-memory-notifier-2.1.0",
}
description = {
    summary = "AwesomeWM RAM popup using Linux procfs",
    homepage = "https://github.com/macunha1/awesomewm-memory-notifier",
    license = "Unlicense",
}
supported_platforms = { "linux" }
dependencies = { "lua >= 5.1, < 5.3" }
build = {
    type = "builtin",
    modules = {
        awesomewm_memory_notifier = "memory.lua",
        ["plugins.memory-notifier"] = "lua/plugins/memory-notifier.lua",
    },
    copy_directories = {},
}
