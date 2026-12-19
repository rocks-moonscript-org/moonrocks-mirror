-- LuaRocks rockspec for the Termite Lua binding.
--
-- The rock compiles bindings/lua/termite.c against an installed Termite C
-- library: a release archive, the Homebrew formula, the vcpkg port, or a
-- library built from a checkout with `cargo build --release -p termite-tui-ffi`.
-- Point LuaRocks at it with TERMITE_DIR (the directory holding include/ and
-- lib/) or with TERMITE_INCDIR and TERMITE_LIBDIR:
--
--   luarocks make packaging/luarocks/termite-tui-scm-1.rockspec TERMITE_DIR=/path/to/termite
--
-- packaging/render.py turns this file into termite-tui-VERSION-1.rockspec for
-- a release, which builds from the matching `vVERSION` tag.
--
-- The rock is named termite-tui, like the crate and the Python distribution;
-- up to 0.5 the rockspec was named termite (D-27). The Lua modules it installs
-- are still `termite` and `termite_authoring`.
rockspec_format = "3.0"
package = "termite-tui"
version = "1.0.0rc1-1"
source = {
   url = "git+https://github.com/vanedaltro/termite.git",
   tag = "v1.0.0-rc.1",
}
description = {
   summary = "Lua binding for the Termite terminal UI runtime",
   detailed = [[
Termite renders terminal user interfaces from a retained scene. This rock
provides the `termite` module (sessions, input, drawing, the scene protocol
and the event loop) and the pure-Lua `termite_authoring` helpers. It needs
the Termite C library, termite_ffi, at build and run time.
]],
   homepage = "https://github.com/vanedaltro/termite",
   license = "MIT OR Apache-2.0",
}
dependencies = {
   "lua >= 5.4, < 5.6",
}
external_dependencies = {
   TERMITE = {
      header = "termite.h",
      library = "termite_ffi",
   },
   platforms = {
      windows = {
         -- MSVC links the import library termite_ffi.dll.lib.
         TERMITE = {
            header = "termite.h",
            library = "termite_ffi.dll",
         },
      },
   },
}
build = {
   type = "builtin",
   modules = {
      termite = {
         sources = { "bindings/lua/termite.c" },
         libraries = { "termite_ffi" },
         incdirs = { "$(TERMITE_INCDIR)" },
         libdirs = { "$(TERMITE_LIBDIR)" },
      },
      termite_authoring = "bindings/lua/termite_authoring.lua",
   },
   platforms = {
      windows = {
         modules = {
            termite = {
               sources = { "bindings/lua/termite.c" },
               libraries = { "termite_ffi.dll" },
               incdirs = { "$(TERMITE_INCDIR)" },
               libdirs = { "$(TERMITE_LIBDIR)" },
            },
         },
      },
   },
}
