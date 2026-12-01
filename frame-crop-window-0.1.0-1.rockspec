package = "frame-crop-window"
version = "0.1.0-1"
source = {
    url = "git+https://github.com/airobushotpot/frame-crop-window.git",
    tag = "v0.1.0",
    dir = "frame-crop-window",
}
description = {
    summary = "Plan focal-point crop windows for paired video reference frames",
    detailed = [[
        Compute a bounded, zero-based crop rectangle at a requested aspect
        ratio, keeping an optional normalized focal point near the middle.
        Use the same target ratio for start and end images. Image to Video AI
        accepts both prepared images as endpoints for an AI-generated clip.
    ]],
    homepage = "https://imagetovideoai.tools/frames-to-video",
    license = "MIT",
}
dependencies = {
    "lua >= 5.1",
}
build = {
    type = "builtin",
    modules = {
        frame_crop_window = "frame_crop_window.lua",
    },
    copy_directories = {},
}
