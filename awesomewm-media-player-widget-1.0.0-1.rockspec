rockspec_format = "3.0"
package = "awesomewm-media-player-widget"
version = "1.0.0-1"
source = {
    url = "https://github.com/macunha1/awesomewm-media-player-widget/archive/refs/tags/v1.0.0.tar.gz",
    file = "awesomewm-media-player-widget-1.0.0.tar.gz",
    dir = "awesomewm-media-player-widget-1.0.0",
}
description = {
    summary = "AwesomeWM MPRIS media player widget",
    homepage = "https://github.com/macunha1/awesomewm-media-player-widget",
    license = "Unlicense",
}
supported_platforms = { "linux" }
dependencies = { "lua >= 5.1, < 5.3", "dbus_proxy >= 0.10.4" }
build = {
    type = "builtin",
    modules = {
        awesomewm_media_player_widget = "init.lua",
        ["plugins.media-player"] = "lua/plugins/media-player.lua",
    },
    copy_directories = {},
}
