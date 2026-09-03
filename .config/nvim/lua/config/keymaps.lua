-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "jk", "<Esc>")

local function yank_path_with_line(modifier)
  return function()
    local path = vim.fn.expand("%" .. modifier)
    local mode = vim.fn.mode()
    local text
    if mode == "v" or mode == "V" or mode == "\22" then
      local s, e = vim.fn.line("v"), vim.fn.line(".")
      if s > e then
        s, e = e, s
      end
      text = s == e and string.format("%s:%d", path, s) or string.format("%s:%d-%d", path, s, e)
    else
      text = string.format("%s:%d", path, vim.fn.line("."))
    end
    vim.fn.setreg("+", text)
    vim.notify("Copied: " .. text)
  end
end

vim.keymap.set({ "n", "x" }, "<leader>yr", yank_path_with_line(":."), { desc = "[Y]ank [R]elative path with line" })
vim.keymap.set({ "n", "x" }, "<leader>ya", yank_path_with_line(":p"), { desc = "[Y]ank [A]bsolute path with line" })
