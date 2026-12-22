rockspec_format = "3.0"
package = "control4-harness"
version = "1.0.0-1"

source = {
  url = "git+https://github.com/driverforge/control4-harness.git",
  tag = "v1.0.0",
}

description = {
  summary = "Driverforge test harness for Control4 drivers",
  homepage = "https://github.com/driverforge/control4-harness",
  license = "MIT",
}

dependencies = {
  "lua >= 5.1, < 5.2",
  "dkjson >= 2.8",
  "lua-zip >= 0.2",
  "luaexpat >= 1.5.2",
  "luafilesystem >= 1.8",
  "openssl >= 0.9.1",
}

test = { type = "busted" }

build = {
  type = "builtin",
  modules = {
    ["driverforge.harness"] = "driverforge/harness.lua",
    ["driverforge.harness.clock"] = "driverforge/harness/clock.lua",
    ["driverforge.harness.color"] = "driverforge/harness/color.lua",
    ["driverforge.harness.api_versions"] = "driverforge/harness/api_versions.lua",
    ["driverforge.harness.bindings"] = "driverforge/harness/bindings.lua",
    ["driverforge.harness.certificates"] = "driverforge/harness/certificates.lua",
    ["driverforge.harness.crypto"] = "driverforge/harness/crypto.lua",
    ["driverforge.harness.datetime"] = "driverforge/harness/datetime.lua",
    ["driverforge.harness.encoding"] = "driverforge/harness/encoding.lua",
    ["driverforge.harness.files"] = "driverforge/harness/files.lua",
    ["driverforge.harness.http"] = "driverforge/harness/http.lua",
    ["driverforge.harness.interaction"] = "driverforge/harness/interaction.lua",
    ["driverforge.harness.media"] = "driverforge/harness/media.lua",
    ["driverforge.harness.mocks"] = "driverforge/harness/mocks.lua",
    ["driverforge.harness.mqtt"] = "driverforge/harness/mqtt.lua",
    ["driverforge.harness.network"] = "driverforge/harness/network.lua",
    ["driverforge.harness.peripherals"] = "driverforge/harness/peripherals.lua",
    ["driverforge.harness.programming"] = "driverforge/harness/programming.lua",
    ["driverforge.harness.project"] = "driverforge/harness/project.lua",
    ["driverforge.harness.scheduler"] = "driverforge/harness/scheduler.lua",
    ["driverforge.harness.tcp"] = "driverforge/harness/tcp.lua",
    ["driverforge.harness.values"] = "driverforge/harness/values.lua",
    ["driverforge.harness.xml"] = "driverforge/harness/xml.lua",
  },
}
