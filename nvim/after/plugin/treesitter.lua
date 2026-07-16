-- 1. Initialize the new top-level module (replaces the old .configs)
require('nvim-treesitter').setup()

-- 2. Modern replacement for 'ensure_installed'
-- The new main branch API natively treats this as a safe no-op if already installed
require('nvim-treesitter').install({ "c", "lua", "rust" })

-- 3. Modern replacement for 'highlight = { enable = true }' and 'auto_install = true'
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    -- Activate modern, native Tree-sitter syntax highlighting
    pcall(vim.treesitter.start, args.buf)

    -- Replicate 'auto_install = true' logic dynamically
    local lang = vim.treesitter.language.get_lang(args.match) or args.match
    local ts = require('nvim-treesitter')
    
    -- Backward-compatible check for installed parsers across main branch subversions
    local ts_config = require('nvim-treesitter.config')
    local get_installed = ts_config.get_installed or ts_config.installed_parsers
    local installed = get_installed and get_installed() or {}

    if vim.tbl_contains(ts.get_available(), lang) and not vim.tbl_contains(installed, lang) then
      ts.install({ lang })
    end
  end,
})
