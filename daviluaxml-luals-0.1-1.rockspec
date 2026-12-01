
rockspec_format = "3.0"
package = "daviluaxml-luals"
version = "0.1-1"

source = 
{
   url = "git+https://github.com/pessoa736/DLuaXML",
   tag = "2.1-2"
}

description = 
{
   summary = "LuaLS definitions for DaviLuaXML",
   homepage = "https://github.com/pessoa736/DLuaXML",
   license = "MIT"
}

dependencies = 
{
   "lua >= 5.4",
   "lpeg",
   "inspect"
}



build = 
{ type = "lls-addon" }
