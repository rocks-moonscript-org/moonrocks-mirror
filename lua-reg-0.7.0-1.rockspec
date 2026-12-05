rockspec_format = "3.0"
package = "lua-reg"
version = "0.7.0-1"

source = {
   url = "git+https://github.com/Luca96/lua-reg.git",
   tag = "v0.7.0",
}

description = {
   summary = "A pure-Lua regular expression engine",
   detailed = [[
      Patterns are compiled to an NFA and matched in time linear in the length of the
      string: quantifiers ({n,m}, *, +, ?), sets and ranges ([a-z0-9], [^abc]), groups,
      unions (a|b) and subroutine-style backreferences (\1 .. \5). The Reg class offers
      matches, find, finder, findall and split (plain lists). Byte mode by default, or a
      UTF-8 mode (Reg(p, "u")) that reads one UTF-8 character at a time. ':' is the escape
      character; no dependencies.
   ]],
   homepage = "https://github.com/Luca96/lua-reg",
   license = "MIT",
   labels = { "regex", "string", "utf8" },
}

dependencies = {
   "lua >= 5.1, < 5.5",
}

test_dependencies = {
   "busted",
}

test = {
   type = "busted",
   flags = { "--exclude-tags=knownbug" },
}

build = {
   type = "builtin",
   modules = {
      luareg = "src/luareg.lua",
      ["luareg.parser"] = "src/luareg/parser.lua",
      ["luareg.nfa"] = "src/luareg/nfa.lua",
      ["luareg.utf8"] = "src/luareg/utf8.lua",
   },
}
