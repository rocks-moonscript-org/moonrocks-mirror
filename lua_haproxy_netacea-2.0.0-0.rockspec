rockspec_format = "3.0"

package = "lua_haproxy_netacea"
version = "2.0.0-0"

source = {
	url = "git+https://github.com/netacea/lua_haproxy_netacea.git"
}

description = {
	summary = "HAProxy Lua module for Netacea bot management integrations",
	homepage = "https://netacea.com/",
	maintainer = "Netacea Ltd.",
	license = "GPL-3.0"
}

dependencies = {
	"lua >= 5.4",
	"lua-cjson",
	"lua-zlib >= 1.3, < 1.4",
	"openssl"
}

build = {
	type = "builtin",
	modules = {
		lua_haproxy_netacea = "lua/lua_haproxy_netacea.lua",
		netacea_aws_sigv4 = "lua/netacea_aws_sigv4.lua",
		netacea_config = "lua/netacea_config.lua",
		netacea_constants = "lua/netacea_constants.lua",
		netacea_cookies = "lua/netacea_cookies.lua",
		netacea_headers = "lua/netacea_headers.lua",
		netacea_ingest = "lua/netacea_ingest.lua",
		netacea_ingest_queue = "lua/netacea_ingest_queue.lua",
		netacea_ingest_record = "lua/netacea_ingest_record.lua",
		netacea_kinesis = "lua/netacea_kinesis.lua",
		netacea_mitigation = "lua/netacea_mitigation.lua",
		netacea_protector = "lua/netacea_protector.lua",
		netacea_s3 = "lua/netacea_s3.lua",
		netacea_session = "lua/netacea_session.lua",
		netacea_txn = "lua/netacea_txn.lua",
		netacea_util = "lua/netacea_util.lua"
	}
}
