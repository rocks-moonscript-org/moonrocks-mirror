package = "programmatic-slug-builder"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/programmatic-slug-builder.git",
   tag = "v1.0.0"
}
description = {
   summary = "Build URL slugs for programmatic SEO pages from a template and a CSV.",
   detailed = "Lua library and command line: fill a template such as {service}-in-{city} from each row of a CSV, lowercase it, fold accented Latin letters, join with hyphens, and report duplicate, over-length and empty slugs. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/programmatic-seo",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["programmatic_slug_builder"] = "programmatic_slug_builder/init.lua"
   },
   install = {
      bin = { ["programmatic-slug-builder"] = "bin/programmatic-slug-builder" }
   }
}
