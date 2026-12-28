package = "kong-plugin-vpndetection"
version = "1.0.1-1"
source = {
    url = "git+https://github.com/vpndetection-io/kong-plugin.git",
    tag = "v1.0.1",
}
description = {
    summary = "Refuse visitors on a VPN, Tor or a proxy in Kong, or tell your services about them",
    detailed = [[
        The official VPNDetection plugin for Kong Gateway. It looks each visitor's IP address up before their request
        reaches your service, and refuses the ones you name: people on a VPN, Tor or a proxy, scripts on rented servers,
        a country or a network. Everyone else goes on to your service, with what their address hides behind in headers.
    ]],
    homepage = "https://github.com/vpndetection-io/kong-plugin",
    license = "MIT",
}
dependencies = {
    "lua >= 5.1",
    "lua-resty-vpndetection >= 1.1.2",
}
build = {
    type = "builtin",
    modules = {
        ["kong.plugins.vpndetection.handler"] = "kong/plugins/vpndetection/handler.lua",
        ["kong.plugins.vpndetection.schema"] = "kong/plugins/vpndetection/schema.lua",
        ["kong.plugins.vpndetection.settings"] = "kong/plugins/vpndetection/settings.lua",
    },
}
