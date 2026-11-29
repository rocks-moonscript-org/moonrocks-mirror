-- apip-plugins meta-rock: the set of optional plugins built into APIP images.
--
-- This rock contains no code. Its dependencies pin, with ==, the exact plugin
-- rock versions in the set; luarocks installs them (and the libraries they pin)
-- when the APIP image build runs `luarocks install apip-plugins <version>`.
--
-- This scm rockspec is the working copy. A release copies it to
-- rockspecs/apip-plugins-X.Y.Z-1.rockspec with a fixed version and git tag,
-- then publishes that file. See README.md.

rockspec_format = "3.0"
package = "apip-plugins"
version = "0.0.0-1"

source = {
  url = "git+https://github.com/veecode-gateway/apip-plugins.git",
  tag = "v0.0.0",
}

description = {
  summary = "Pinned set of optional Kong plugins built into VeeCode APIP images",
  homepage = "https://github.com/veecode-gateway/apip-plugins",
  license = "Apache-2.0",
}

dependencies = {
  "lua >= 5.1",
  -- One line per plugin rock, exact version, with a comment on why it is in
  -- the set or pinned there. Example:
  -- "apip-plugin-mtls-auth == 1.0.0.1-1",  -- mTLS client auth (Enterprise-only in Kong)
}

build = {
  type = "none",
}
