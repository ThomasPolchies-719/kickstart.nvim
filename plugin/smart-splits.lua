-- ─────────────────────────────────────────────────────────────────────────
--  ~/.config/nvim/plugin/smart-splits.lua
--  Neovim auto-loads every file in plugin/, so your existing init.lua is
--  untouched. Delete this file to undo everything it does.
--
--  • Ctrl+h/j/k/l        move between Neovim splits, then on into the next
--                        WezTerm pane (or tmux pane, when inside tmux)
--  • Ctrl+Shift+Arrows   resize splits the same way
--  • Tokyo Night (night) with a transparent background, so WezTerm's glass
--    shows through
-- ─────────────────────────────────────────────────────────────────────────

vim.pack.add({
  { src = 'https://github.com/smart-splits-nvim/smart-splits.nvim', version = vim.version.range('3') },
  'https://github.com/smart-splits-nvim/backend-wezterm',
  'https://github.com/smart-splits-nvim/backend-tmux',
  'https://github.com/folke/tokyonight.nvim',
})

-- ── Theme ───────────────────────────────────────────────────────────────
require('tokyonight').setup({
  style = 'night',
  transparent = true,
  styles = { sidebars = 'transparent', floats = 'transparent' },
})
vim.cmd.colorscheme('tokyonight-night')

-- ── smart-splits ────────────────────────────────────────────────────────
-- tmux first: when you're inside tmux, it's the inner multiplexer.
require('smart-splits').setup({
  mux = {
    backend = { 'smart-splits-backend-tmux', 'smart-splits-backend-wezterm' },
  },
  move = { at_edge = 'stop' },
})

local ss = require('smart-splits')
local map = function(lhs, fn, desc)
  vim.keymap.set({ 'n', 't' }, lhs, fn, { desc = desc, silent = true })
end

map('<C-h>', ss.move_cursor_left, 'Move to left split/pane')
map('<C-j>', ss.move_cursor_down, 'Move to lower split/pane')
map('<C-k>', ss.move_cursor_up, 'Move to upper split/pane')
map('<C-l>', ss.move_cursor_right, 'Move to right split/pane')

map('<C-S-Left>', ss.resize_left, 'Resize left')
map('<C-S-Down>', ss.resize_down, 'Resize down')
map('<C-S-Up>', ss.resize_up, 'Resize up')
map('<C-S-Right>', ss.resize_right, 'Resize right')
