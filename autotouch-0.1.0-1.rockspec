rockspec_format = "3.0"
package = "autotouch"
version = "0.1.0-1"

source = {
   url = "git+https://github.com/Autotouch-AI/autotouch-lua.git",
   tag = "v0.1.0",
}

description = {
   summary = "Official Lua SDK for the Autotouch AI B2B sales engagement REST API.",
   detailed = [[
Autotouch is the AI-first sales engagement platform for growing sales teams.
AI agents research accounts, find verified emails and mobiles, build sequences
and queue parallel-dialer calls. Reps approve every email and message before
it goes out, and have the conversations.

This rock provides an official Lua 5.1-5.4 client for the Autotouch Developer
REST API (authentication check, leads CRUD/query/contact-channels/upsert/delete,
and companies CRUD/query/delete) with an injectable HTTP transport and built-in
JSON codec.
]],
   homepage = "https://www.autotouch.ai",
   issues_url = "https://github.com/Autotouch-AI/autotouch-lua/issues",
   maintainer = "Autotouch AI <support@autotouch.ai>",
   license = "MIT",
   labels = {
      "autotouch",
      "sales",
      "b2b",
      "outbound",
      "crm",
      "sdk",
      "api",
   },
}

dependencies = {
   "lua >= 5.1, < 5.5",
}

build = {
   type = "builtin",
   modules = {
      ["autotouch"] = "src/autotouch.lua",
   },
}
