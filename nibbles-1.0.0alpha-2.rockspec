package = "nibbles"
version = "1.0.0alpha-2"
source = {
   url = "git+https://github.com/Joao-Feijao/Lua-Nibbles/",
   tag = "v1.0.0-alpha-2"
}
description = {
   summary = "Lua module for managing nibbles using 4-bit register structures and bit intrinsics equivalents",
   detailed = [[
        Nibbles is a pure-Lua module that features 4-bit register objects with 
        operator overloading, SWAR/Anchored modes, Big/Little-Endian layouts, 
        bit intrinsics equivalents, and multi-scale output — zero C dependencies, 
        built for Lua 5.4, compatible with Lua 5.5.
   ]],
   homepage = "https://github.com/Joao-Feijao/Lua-Nibbles/",
   license = "MIT"
}
dependencies = {
   "lua >= 5.4"
}
build = {
   type = "builtin",
   modules = {
      ["nibbles"] = "init.lua",
      ["nibbles.nibbles54"] = "nibbles54.lua"
   }
}