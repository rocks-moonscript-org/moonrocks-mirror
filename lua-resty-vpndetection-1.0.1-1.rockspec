package = "lua-resty-vpndetection"
version = "1.0.1-1"
source = {
    url = "git+https://github.com/vpndetection-io/lua-resty-vpndetection.git",
    tag = "v1.0.1",
}
description = {
    summary = "Refuse visitors on a VPN, Tor or a proxy, or tell your app about them, with VPNDetection",
    detailed = [[
        The official VPNDetection library for OpenResty. It looks each new visitor's IP address up before your own code
        runs for them, refuses the ones on a VPN, Tor or a proxy that you name, and leaves the answer about everyone
        else in ngx.ctx and in request headers.
    ]],
    homepage = "https://github.com/vpndetection-io/lua-resty-vpndetection",
    license = "MIT",
}
dependencies = {
    "lua >= 5.1",
    "lua-resty-http >= 0.17.1",
}
build = {
    type = "builtin",
    modules = {
        ["resty.vpndetection"] = "lib/resty/vpndetection.lua",
    },
}
