rockspec_format = "3.0"
package = "hecate-doc"
version = "0.1.0rc4-0"

source = {
  url = "git+https://github.com/hecate-framework/hecate-doc.git",
  tag = "0.1.0rc4-0",
}

description = {
  summary = "Documentation generator and static site builder with an MDN-like theme: guides in Markdown, code reference from LuaLS annotations, configuration reference, locales, search.",
  homepage = "https://github.com/hecate-framework/hecate",
  license = "MIT",
}

dependencies = {
  "lua >= 5.5, < 5.6",
  "hecate-core",
  "hecate-reactor",
  "hecate-json",
  "hecate-unicode",
}

build = {
  type = "builtin",
  modules = {
    ["hecate.doc"] = "src/hecate/doc/init.lua",
    ["hecate.doc.build"] = "src/hecate/doc/build.lua",
    ["hecate.doc.config"] = "src/hecate/doc/config.lua",
    ["hecate.doc.errors"] = "src/hecate/doc/errors.lua",
    ["hecate.doc.file_system"] = "src/hecate/doc/file_system.lua",
    ["hecate.doc.front_matter"] = "src/hecate/doc/front_matter.lua",
    ["hecate.doc.highlight"] = "src/hecate/doc/highlight.lua",
    ["hecate.doc.internal.case_fold"] = "src/hecate/doc/internal/case_fold.lua",
    ["hecate.doc.internal.generated_page"] = "src/hecate/doc/internal/generated_page.lua",
    ["hecate.doc.internal.html"] = "src/hecate/doc/internal/html.lua",
    ["hecate.doc.internal.options"] = "src/hecate/doc/internal/options.lua",
    ["hecate.doc.internal.page_id"] = "src/hecate/doc/internal/page_id.lua",
    ["hecate.doc.internal.paths"] = "src/hecate/doc/internal/paths.lua",
    ["hecate.doc.internal.portable_name"] = "src/hecate/doc/internal/portable_name.lua",
    ["hecate.doc.internal.project_documentation"] = "src/hecate/doc/internal/project_documentation.lua",
    ["hecate.doc.internal.renamed_options"] = "src/hecate/doc/internal/renamed_options.lua",
    ["hecate.doc.internal.safe_write"] = "src/hecate/doc/internal/safe_write.lua",
    ["hecate.doc.internal.text"] = "src/hecate/doc/internal/text.lua",
    ["hecate.doc.licences"] = "src/hecate/doc/licences.lua",
    ["hecate.doc.luals"] = "src/hecate/doc/luals.lua",
    ["hecate.doc.markdown"] = "src/hecate/doc/markdown.lua",
    ["hecate.doc.memory_file_system"] = "src/hecate/doc/memory_file_system.lua",
    ["hecate.doc.navigation"] = "src/hecate/doc/navigation.lua",
    ["hecate.doc.page"] = "src/hecate/doc/page.lua",
    ["hecate.doc.project"] = "src/hecate/doc/project.lua",
    ["hecate.doc.reference"] = "src/hecate/doc/reference.lua",
    ["hecate.doc.reference_site"] = "src/hecate/doc/reference_site.lua",
    ["hecate.doc.search"] = "src/hecate/doc/search.lua",
    ["hecate.doc.site"] = "src/hecate/doc/site.lua",
    ["hecate.doc.system_file_system"] = "src/hecate/doc/system_file_system.lua",
    ["hecate.doc.theme"] = "src/hecate/doc/theme/init.lua",
    ["hecate.doc.theme.layout"] = "src/hecate/doc/theme/layout.lua",
    ["hecate.doc.theme.strings"] = "src/hecate/doc/theme/strings.lua",
  },
}
