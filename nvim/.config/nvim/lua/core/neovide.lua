if not vim.g.neovide then
    return
end

vim.g.moonflyTransparent = true

local g = vim.g
local opt = vim.opt
local keymap = vim.keymap.set

-- opt.guifont = table.concat({
--     'Maple Mono NF',
--     'Symbols Nerd Font Mono',
--     'Noto Color Emoji',
-- }, ',') .. ':h13:#h-full:#e-antialias:'

opt.linespace = 0

g.neovide_scale_factor = 1.0

-- Most normal monitors are RGBH.
-- Only useful if you use #e-subpixelantialias in guifont.
g.neovide_pixel_geometry = 'RGBH'

-- Lower contrast/gamma can look closer to Alacritty-like rendering.
g.neovide_text_gamma = 0.0
g.neovide_text_contrast = 0.5

-- =========================================================
-- Padding / spacing
-- =========================================================

g.neovide_padding_top = 10
g.neovide_padding_bottom = 10
g.neovide_padding_left = 12
g.neovide_padding_right = 12

-- =========================================================
-- Transparency / blur / window polish
-- =========================================================

-- Whole-window opacity.
-- Lower than 1.0 makes the UI feel more glassy.
g.neovide_opacity = 1.0

-- Background opacity for Normal.
g.neovide_normal_opacity = 1.0

-- Window blur; mostly macOS-focused.
g.neovide_window_blurred = true

-- Floating window blur.
-- Higher = more obvious float separation.
g.neovide_floating_blur_amount_x = 6.0
g.neovide_floating_blur_amount_y = 6.0

-- Floating window shadow.
g.neovide_floating_shadow = true
g.neovide_floating_z_height = 18
g.neovide_light_angle_degrees = 45
g.neovide_light_radius = 8

-- Rounded floating windows.
-- 0.0 disables; 1.0 is very round.
g.neovide_floating_corner_radius = 0.35

-- Windows-only.
g.neovide_corner_preference = 'round'

-- =========================================================
-- Smooth scrolling / animated windows
-- =========================================================

-- Window movement animation, e.g. :split layout changes.
-- Higher = more visible split/window movement.
g.neovide_position_animation_length = 0.45

-- Smooth scroll duration.
-- Higher = more cinematic scrolling.
g.neovide_scroll_animation_length = 0.42

-- When jumping far, animate more of the distance.
-- 1 = subtle, 9999 = dramatic full-distance animation.
g.neovide_scroll_animation_far_lines = 9999

-- =========================================================
-- Cursor animation
-- =========================================================

-- Main cursor travel animation.
-- Higher = slower / more visible.
g.neovide_cursor_animation_length = 0.6

-- Short movements while typing.
g.neovide_cursor_short_animation_length = 0.05

-- Cursor trail.
-- 0.0 = no trail, 1.0 = maximum smear.
g.neovide_cursor_trail_size = 1.0

g.neovide_cursor_antialiasing = true

-- Keep false so insert-mode typing does not feel mushy.
g.neovide_cursor_animate_in_insert_mode = false

-- Animate command-line cursor too.
g.neovide_cursor_animate_command_line = true

-- Keep enabled unless you notice command-line cursor weirdness.
g.neovide_cursor_hack = true

-- =========================================================
-- Cursor particles / VFX
-- =========================================================

-- Options:
-- "", "railgun", "torpedo", "pixiedust", "sonicboom", "ripple", "wireframe"
g.neovide_cursor_vfx_mode = 'railgun'

-- Dramatic but still usable railgun preset.
g.neovide_cursor_vfx_opacity = 255.0
g.neovide_cursor_vfx_particle_lifetime = 0.65
g.neovide_cursor_vfx_particle_highlight_lifetime = 0.25
g.neovide_cursor_vfx_particle_density = 1.1
g.neovide_cursor_vfx_particle_speed = 12.0

-- Railgun-specific shape controls.
g.neovide_cursor_vfx_particle_phase = 1.8
g.neovide_cursor_vfx_particle_curl = 0.6

-- =========================================================
-- Progress bar
-- =========================================================

g.neovide_progress_bar_enabled = true
g.neovide_progress_bar_height = 6.0
g.neovide_progress_bar_animation_speed = 260.0
g.neovide_progress_bar_hide_delay = 0.35

-- =========================================================
-- Input / UX
-- =========================================================

g.neovide_hide_mouse_when_typing = true
g.neovide_message_area_drag_selection = true

-- IME input. Keep true unless it interferes with normal-mode keys.
g.neovide_input_ime = true

-- Touchscreen tuning.
g.neovide_touch_deadzone = 6.0
g.neovide_touch_drag_timeout = 0.17

-- =========================================================
-- Refresh / performance
-- =========================================================

-- Only applies when not using vsync.
g.neovide_refresh_rate = 144

-- Lower idle refresh rate saves power when unfocused.
g.neovide_refresh_rate_idle = 5

-- Forces constant redraw.
-- Keep false unless animations seem to stop too early.
g.neovide_no_idle = false

-- Shows frametime graph.
g.neovide_profiler = false

-- =========================================================
-- Window behavior
-- =========================================================

g.neovide_fullscreen = false
g.neovide_remember_window_size = true
g.neovide_confirm_quit = true

-- Only relevant when connecting to external/headless Neovim.
-- "always_quit", "always_detach", "prompt"
g.neovide_detach_on_quit = 'prompt'

-- =========================================================
-- Keymaps
-- =========================================================

local function set_scale(scale)
    g.neovide_scale_factor = scale
end

keymap('n', '<C-=>', function()
    set_scale(g.neovide_scale_factor + 0.1)
end, { desc = 'Neovide increase scale' })

keymap('n', '<C-->', function()
    set_scale(g.neovide_scale_factor - 0.1)
end, { desc = 'Neovide decrease scale' })
