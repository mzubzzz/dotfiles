local plugins = {
  { src = 'https://github.com/nvim-telescope/telescope.nvim', name = 'telescope.nvim', version = '0.1.6' },
  { src = 'https://github.com/nvim-lua/plenary.nvim' },
  { src = 'https://github.com/folke/tokyonight.nvim' },
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
  { src = 'https://github.com/tpope/vim-fugitive' },
  { src = 'https://github.com/mbbill/undotree' },
  { src = 'https://github.com/numToStr/Comment.nvim' },
  { src = 'https://github.com/norcalli/nvim-colorizer.lua' },
  { src = 'https://github.com/iamcco/markdown-preview.nvim' },
  { src = 'https://github.com/tigion/nvim-asciidoc-preview' },
  { src = 'https://github.com/stevearc/oil.nvim' },
  { src = 'https://github.com/JezerM/oil-lsp-diagnostics.nvim' },
  { src = 'https://github.com/echasnovski/mini.nvim' },
  { src = 'https://github.com/mfussenegger/nvim-jdtls' },
  { src = 'https://github.com/CopilotC-Nvim/CopilotChat.nvim' },
  { src = 'https://github.com/junegunn/vim-easy-align' },
}

vim.pack.add(plugins, { load = true })

-- markdown-preview.nvim needs its app built (packer's `run` hook isn't replicated
-- by vim.pack). Run :MkdpInstall once in ~/.local/share/nvim/site/pack/core/opt/markdown-preview.nvim/app
vim.api.nvim_create_user_command('MkdpInstall', function()
  local mkdp_app = vim.fn.stdpath('data') .. '/site/pack/core/opt/markdown-preview.nvim/app'
  vim.system({ 'npm', 'install' }, { cwd = mkdp_app }, function(res)
    if res.code == 0 then
      vim.notify('markdown-preview: npm install complete', vim.log.levels.INFO)
    else
      vim.notify('markdown-preview: npm install failed (code ' .. res.code .. ')', vim.log.levels.ERROR)
    end
  end)
end, { desc = 'Install markdown-preview app dependencies' })

vim.cmd('colorscheme tokyonight')

require('nvim-treesitter.config').setup({
  ensure_installed = {
    'lua', 'vim', 'vimdoc', 'query', 'c', 'python',
    'go', 'vue', 'javascript', 'typescript', 'tsx',
    'markdown', 'markdown_inline',
  },
  modules = {},
  ignore_install = {},
  sync_install = false,
  auto_install = true,
  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
  },
})

require('Comment').setup()
require('colorizer').setup()
require('oil').setup()
require('oil-lsp-diagnostics').setup({
  count = true,
  parent_dirs = true,
  diagnostic_colors = {
    error = 'DiagnosticError',
    warn = 'DiagnosticWarn',
    info = 'DiagnosticInfo',
    hint = 'DiagnosticHint',
  },
  diagnostic_symbols = {
    error = '',
    warn = '',
    info = '',
    hint = '󰌶',
  },
})

local statusline = require('mini.statusline')
statusline.setup({ use_icons = true })
require('mini.icons').setup()

require('CopilotChat').setup({})
