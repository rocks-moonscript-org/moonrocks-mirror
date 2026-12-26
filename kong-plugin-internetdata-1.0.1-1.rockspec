package = "kong-plugin-internetdata"
version = "1.0.1-1"
source = {
    url = "git+https://github.com/internetdata/kong-plugin.git",
    tag = "v1.0.1",
}
description = {
    summary = "Look up every visitor's IP address in Kong: country, network, company, VPN, proxy and Tor",
    detailed = [[
        The official InternetData plugin for Kong Gateway. It looks up every visitor before their request reaches your
        service, hands the service their country, network and company in request headers, and can refuse visitors by any
        of those, or by whether they come through a VPN, a proxy or Tor.
    ]],
    homepage = "https://github.com/internetdata/kong-plugin",
    license = "MIT",
}
dependencies = {
    "lua >= 5.1",
    "lua-resty-internetdata >= 1.1.1",
}
build = {
    type = "builtin",
    modules = {
        ["kong.plugins.internetdata.handler"] = "kong/plugins/internetdata/handler.lua",
        ["kong.plugins.internetdata.schema"] = "kong/plugins/internetdata/schema.lua",
        ["kong.plugins.internetdata.settings"] = "kong/plugins/internetdata/settings.lua",
    },
}
