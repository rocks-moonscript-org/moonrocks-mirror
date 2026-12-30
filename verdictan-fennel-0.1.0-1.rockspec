package = "verdictan-fennel"
version = "0.1.0-1"
source = { url = "git+https://github.com/verdictan/sdk.git", tag = "v0.1.0" }
description = {
  summary = "Verdictan gateway and API client for Fennel",
  homepage = "https://github.com/verdictan/sdk", license = "MIT"
}
dependencies = {"lua >= 5.2", "verdictan >= 0.1.0", "fennel >= 1.5"}
build = {
  type = "command",
  build_command = "fennel --compile fennel/verdictan_fennel.fnl > verdictan_fennel.lua",
  install = { lua = { verdictan_fennel = "verdictan_fennel.lua" } }
}
