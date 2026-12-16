rockspec_format = "3.0"
package = "hecate-doc"
version = "0.1.0-1"

source = {
  url = "git+https://github.com/hecate-framework/hecate-doc.git",
  tag = "0.1.0-1",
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
  install = {
    lua = {
      ["hecate.doc.theme.assets.brand.LICENSE"] = "src/hecate/doc/theme/assets/brand/LICENSE",
      ["hecate.doc.theme.assets.brand.favicon_svg"] = "src/hecate/doc/theme/assets/brand/favicon.svg",
      ["hecate.doc.theme.assets.brand.hecate-logo-horizontal-on-dark_svg"] = "src/hecate/doc/theme/assets/brand/hecate-logo-horizontal-on-dark.svg",
      ["hecate.doc.theme.assets.brand.hecate-logo-horizontal_svg"] = "src/hecate/doc/theme/assets/brand/hecate-logo-horizontal.svg",
      ["hecate.doc.theme.assets.brand.hecate-mark-compact-on-dark_svg"] = "src/hecate/doc/theme/assets/brand/hecate-mark-compact-on-dark.svg",
      ["hecate.doc.theme.assets.brand.hecate-mark-compact_svg"] = "src/hecate/doc/theme/assets/brand/hecate-mark-compact.svg",
      ["hecate.doc.theme.assets.brand.pattern-trivium-on-dark_svg"] = "src/hecate/doc/theme/assets/brand/pattern-trivium-on-dark.svg",
      ["hecate.doc.theme.assets.brand.pattern-trivium_svg"] = "src/hecate/doc/theme/assets/brand/pattern-trivium.svg",
      ["hecate.doc.theme.assets.fonts.OFL-fira-code_txt"] = "src/hecate/doc/theme/assets/fonts/OFL-fira-code.txt",
      ["hecate.doc.theme.assets.fonts.OFL-fira-sans_txt"] = "src/hecate/doc/theme/assets/fonts/OFL-fira-sans.txt",
      ["hecate.doc.theme.assets.fonts.OFL-stix-two-text_txt"] = "src/hecate/doc/theme/assets/fonts/OFL-stix-two-text.txt",
      ["hecate.doc.theme.assets.fonts.VENDORED_md"] = "src/hecate/doc/theme/assets/fonts/VENDORED.md",
      ["hecate.doc.theme.assets.fonts.fira-code-latin-400-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/fira-code-latin-400-normal.woff2",
      ["hecate.doc.theme.assets.fonts.fira-code-latin-600-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/fira-code-latin-600-normal.woff2",
      ["hecate.doc.theme.assets.fonts.fira-sans-latin-400-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/fira-sans-latin-400-normal.woff2",
      ["hecate.doc.theme.assets.fonts.fira-sans-latin-500-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/fira-sans-latin-500-normal.woff2",
      ["hecate.doc.theme.assets.fonts.fira-sans-latin-600-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/fira-sans-latin-600-normal.woff2",
      ["hecate.doc.theme.assets.fonts.stix-two-text-latin-400-italic_woff2"] = "src/hecate/doc/theme/assets/fonts/stix-two-text-latin-400-italic.woff2",
      ["hecate.doc.theme.assets.fonts.stix-two-text-latin-400-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/stix-two-text-latin-400-normal.woff2",
      ["hecate.doc.theme.assets.fonts.stix-two-text-latin-600-italic_woff2"] = "src/hecate/doc/theme/assets/fonts/stix-two-text-latin-600-italic.woff2",
      ["hecate.doc.theme.assets.fonts.stix-two-text-latin-600-normal_woff2"] = "src/hecate/doc/theme/assets/fonts/stix-two-text-latin-600-normal.woff2",
      ["hecate.doc.theme.assets.mermaid-init_js"] = "src/hecate/doc/theme/assets/mermaid-init.js",
      ["hecate.doc.theme.assets.mermaid.LICENSE"] = "src/hecate/doc/theme/assets/mermaid/LICENSE",
      ["hecate.doc.theme.assets.mermaid.VENDORED_md"] = "src/hecate/doc/theme/assets/mermaid/VENDORED.md",
      ["hecate.doc.theme.assets.mermaid.mermaid_min_js"] = "src/hecate/doc/theme/assets/mermaid/mermaid.min.js",
      ["hecate.doc.theme.assets.theme-init_js"] = "src/hecate/doc/theme/assets/theme-init.js",
      ["hecate.doc.theme.assets.theme_css"] = "src/hecate/doc/theme/assets/theme.css",
      ["hecate.doc.theme.assets.theme_js"] = "src/hecate/doc/theme/assets/theme.js",
    },
  },
}
