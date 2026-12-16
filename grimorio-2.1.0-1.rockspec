package = "grimorio"
version = "2.1.0-1"

source = {
  url = "git+https://github.com/numeric-lua/grimorio.git",
  tag = "v2.1.0",
}

description = {
  summary = "Grimório: native LÖVR notebook workspace",
  detailed = [[
    A LÖVR-hosted notebook environment with Lua kernels, a built-in molecule
    renderer for chem.scene tables (ball-and-stick, licorice, spacefill, and
    line radii, double-sided cartoon ribbon meshes with a cylinder fallback,
    and translucent surface meshes), 3D extension surfaces, widgets,
    luaplotlib scenes (including live polar series, heatmaps, contours, quiver
    arrows, streamlines, and colourbars with bounded block sampling for large
    fields, deterministic arrow decimation, shared streamplot geometry,
    frame-clipped streamplot runs and arrow heads, and dashed/dotted/none
    streamplot line styles), an editor language service, filterable
    hierarchical notebook navigation, heading outline, and tag index,
    restart-and-run-all, run-selected-and-below, cell source/output copy,
    selected-output clearing, close/reopen and close-other-clean tabs,
    go-to-cell and duplicate-cell actions, cell move and heading navigation
    shortcuts, literal or Lua-pattern find and replace with case/whole-word and
    current-cell options, a cross-notebook search overlay, closable notebook
    tabs with an unsaved-changes guard, a navigable static HTML export with
    reader search, nested lists, definition lists, pipe tables, interactive
    live-preview task lists and wiki links, editable browser task checkboxes,
    italic and grouped/nested blockquote rendering, GitHub-style callouts,
    thematic breaks, strikethrough, highlight, bare-URL autolinks, backslash
    escapes, numbered footnotes with endnote backlinks, ordered-list starts,
    heading permalinks, copyable code blocks, and shared polar geometry, an
    expandable long-output view and notebook-statistics overlay, and a
    dependency-free browser front-end that renders Markdown and Cartesian/polar
    scenes on Canvas with the same geometry contract.  The editor also covers
    cursor motion by cell, line, paragraph, word, sentence, and link, line and
    table editing, bulk save/restart and output folding, and paged command,
    search, outline, tag, and filetree overlays.
  ]],
  homepage = "https://github.com/numeric-lua/grimorio",
  license = "BSD-3-Clause",
}

dependencies = {
  lua = "lua >= 5.1",
}

build = {
  type = "command",
  build_command = "true",
  install_command = [[
    mkdir -p "$(PREFIX)/share/grimorio/scripts" "$(PREFIX)/bin"
    cp -R conf.lua main.lua README.md LICENSE notebook kernel ui extensions assets web webapp \
      "$(PREFIX)/share/grimorio/"
    cp scripts/kernel-gateway.lua scripts/websocket.lua scripts/lsp-stdio.lua \
      "$(PREFIX)/share/grimorio/scripts/"
    cp scripts/grimorio "$(PREFIX)/bin/grimorio"
    cp scripts/grimorio-lsp "$(PREFIX)/bin/grimorio-lsp"
    cp scripts/lua-notebooks "$(PREFIX)/bin/lua-notebooks"
    cp scripts/lua-notebooks-lsp "$(PREFIX)/bin/lua-notebooks-lsp"
    chmod +x "$(PREFIX)/bin/grimorio" "$(PREFIX)/bin/grimorio-lsp" \
      "$(PREFIX)/bin/lua-notebooks" "$(PREFIX)/bin/lua-notebooks-lsp"
  ]],
}
