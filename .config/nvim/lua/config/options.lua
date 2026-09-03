-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Let prettier (via conform, using each project's local node_modules + config)
-- be the only formatter on save. ESLint's own fixable rules can still change
-- code beyond pure style, which drifted saved files away from what projects
-- actually expect; ESLint stays active for diagnostics only.
vim.g.lazyvim_eslint_auto_format = false
