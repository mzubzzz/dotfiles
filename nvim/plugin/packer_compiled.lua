-- Automatically generated packer.nvim plugin loader code

if vim.api.nvim_call_function('has', {'nvim-0.5'}) ~= 1 then
  vim.api.nvim_command('echohl WarningMsg | echom "Invalid Neovim version for packer.nvim! | echohl None"')
  return
end

vim.api.nvim_command('packadd packer.nvim')

local no_errors, error_msg = pcall(function()

_G._packer = _G._packer or {}
_G._packer.inside_compile = true

local time
local profile_info
local should_profile = false
if should_profile then
  local hrtime = vim.loop.hrtime
  profile_info = {}
  time = function(chunk, start)
    if start then
      profile_info[chunk] = hrtime()
    else
      profile_info[chunk] = (hrtime() - profile_info[chunk]) / 1e6
    end
  end
else
  time = function(chunk, start) end
end

local function save_profiles(threshold)
  local sorted_times = {}
  for chunk_name, time_taken in pairs(profile_info) do
    sorted_times[#sorted_times + 1] = {chunk_name, time_taken}
  end
  table.sort(sorted_times, function(a, b) return a[2] > b[2] end)
  local results = {}
  for i, elem in ipairs(sorted_times) do
    if not threshold or threshold and elem[2] > threshold then
      results[i] = elem[1] .. ' took ' .. elem[2] .. 'ms'
    end
  end
  if threshold then
    table.insert(results, '(Only showing plugins that took longer than ' .. threshold .. ' ms ' .. 'to load)')
  end

  _G._packer.profile_output = results
end

time([[Luarocks path setup]], true)
local package_path_str = "/home/mzubzzz/.cache/nvim/packer_hererocks/2.1.1767980792/share/lua/5.1/?.lua;/home/mzubzzz/.cache/nvim/packer_hererocks/2.1.1767980792/share/lua/5.1/?/init.lua;/home/mzubzzz/.cache/nvim/packer_hererocks/2.1.1767980792/lib/luarocks/rocks-5.1/?.lua;/home/mzubzzz/.cache/nvim/packer_hererocks/2.1.1767980792/lib/luarocks/rocks-5.1/?/init.lua"
local install_cpath_pattern = "/home/mzubzzz/.cache/nvim/packer_hererocks/2.1.1767980792/lib/lua/5.1/?.so"
if not string.find(package.path, package_path_str, 1, true) then
  package.path = package.path .. ';' .. package_path_str
end

if not string.find(package.cpath, install_cpath_pattern, 1, true) then
  package.cpath = package.cpath .. ';' .. install_cpath_pattern
end

time([[Luarocks path setup]], false)
time([[try_loadstring definition]], true)
local function try_loadstring(s, component, name)
  local success, result = pcall(loadstring(s), name, _G.packer_plugins[name])
  if not success then
    vim.schedule(function()
      vim.api.nvim_notify('packer.nvim: Error running ' .. component .. ' for ' .. name .. ': ' .. result, vim.log.levels.ERROR, {})
    end)
  end
  return result
end

time([[try_loadstring definition]], false)
time([[Defining packer_plugins]], true)
_G.packer_plugins = {
  ["Comment.nvim"] = {
    config = { "\27LJ\2\n5\0\0\3\0\3\0\0066\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\1K\0\1\0\nsetup\fComment\frequire\0" },
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/Comment.nvim",
    url = "https://github.com/numToStr/Comment.nvim"
  },
  ["CopilotChat.nvim"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/CopilotChat.nvim",
    url = "https://github.com/CopilotC-Nvim/CopilotChat.nvim"
  },
  ["markdown-preview.nvim"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/markdown-preview.nvim",
    url = "https://github.com/iamcco/markdown-preview.nvim"
  },
  ["mini.nvim"] = {
    config = { "\27LJ\2\nn\0\0\4\0\5\0\f6\0\0\0'\2\1\0B\0\2\0029\1\2\0005\3\3\0B\1\2\0016\1\0\0'\3\4\0B\1\2\0029\1\2\1B\1\1\1K\0\1\0\15mini.icons\1\0\1\14use_icons\2\nsetup\20mini.statusline\frequire\0" },
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/mini.nvim",
    url = "https://github.com/echasnovski/mini.nvim"
  },
  ["nvim-asciidoc-preview"] = {
    config = { "\27LJ\2\nB\0\0\3\0\3\0\a6\0\0\0'\2\1\0B\0\2\0029\0\2\0004\2\0\0B\0\2\1K\0\1\0\nsetup\21asciidoc-preview\frequire\0" },
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/nvim-asciidoc-preview",
    url = "https://github.com/tigion/nvim-asciidoc-preview"
  },
  ["nvim-colorizer.lua"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/nvim-colorizer.lua",
    url = "https://github.com/norcalli/nvim-colorizer.lua"
  },
  ["nvim-jdtls"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/nvim-jdtls",
    url = "https://github.com/mfussenegger/nvim-jdtls"
  },
  ["nvim-treesitter"] = {
    config = { "\27LJ\2\n:\0\0\3\0\4\0\0066\0\0\0006\2\1\0009\2\2\0029\2\3\2B\0\2\1K\0\1\0\nstart\15treesitter\bvim\npcall�\1\1\0\5\0\n\0\0146\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\0016\0\3\0009\0\4\0009\0\5\0'\2\6\0005\3\b\0003\4\a\0=\4\t\3B\0\3\1K\0\1\0\rcallback\1\0\1\rcallback\0\0\rFileType\24nvim_create_autocmd\bapi\bvim\nsetup\20nvim-treesitter\frequire\0" },
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/nvim-treesitter",
    url = "https://github.com/nvim-treesitter/nvim-treesitter"
  },
  ["oil-lsp-diagnostics.nvim"] = {
<<<<<<< HEAD
    config = { "\27LJ\2\n�\2\0\0\4\0\b\0\v6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\3\0005\3\4\0=\3\5\0025\3\6\0=\3\a\2B\0\2\1K\0\1\0\23diagnostic_symbols\1\0\4\tinfo\b\nerror\b\twarn\b\thint\t󰌶\22diagnostic_colors\1\0\4\tinfo\19DiagnosticInfo\nerror\20DiagnosticError\twarn\19DiagnosticWarn\thint\19DiagnosticHint\1\0\4\ncount\2\22diagnostic_colors\0\16parent_dirs\2\23diagnostic_symbols\0\nsetup\24oil-lsp-diagnostics\frequire\0" },
=======
    config = { "\27LJ\2\n�\2\0\0\4\0\b\0\v6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\3\0005\3\4\0=\3\5\0025\3\6\0=\3\a\2B\0\2\1K\0\1\0\23diagnostic_symbols\1\0\4\tinfo\b\twarn\b\nerror\b\thint\t󰌶\22diagnostic_colors\1\0\4\tinfo\19DiagnosticInfo\twarn\19DiagnosticWarn\nerror\20DiagnosticError\thint\19DiagnosticHint\1\0\4\23diagnostic_symbols\0\22diagnostic_colors\0\ncount\2\16parent_dirs\2\nsetup\24oil-lsp-diagnostics\frequire\0" },
>>>>>>> ceb5c97 (Update)
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/oil-lsp-diagnostics.nvim",
    url = "https://github.com/JezerM/oil-lsp-diagnostics.nvim"
  },
  ["oil.nvim"] = {
    config = { "\27LJ\2\n1\0\0\3\0\3\0\0066\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\1K\0\1\0\nsetup\boil\frequire\0" },
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/oil.nvim",
    url = "https://github.com/stevearc/oil.nvim"
  },
  ["packer.nvim"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/packer.nvim",
    url = "https://github.com/wbthomason/packer.nvim"
  },
  ["plenary.nvim"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/plenary.nvim",
    url = "https://github.com/nvim-lua/plenary.nvim"
  },
  ["telescope.nvim"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/telescope.nvim",
    url = "https://github.com/nvim-telescope/telescope.nvim"
  },
  ["tokyonight.nvim"] = {
    config = { "\27LJ\2\n:\0\0\3\0\3\0\0056\0\0\0009\0\1\0'\2\2\0B\0\2\1K\0\1\0\27colorscheme tokyonight\bcmd\bvim\0" },
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/tokyonight.nvim",
    url = "https://github.com/folke/tokyonight.nvim"
  },
  undotree = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/undotree",
    url = "https://github.com/mbbill/undotree"
  },
  ["vim-easy-align"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/vim-easy-align",
    url = "https://github.com/junegunn/vim-easy-align"
  },
  ["vim-fugitive"] = {
    loaded = true,
    path = "/home/mzubzzz/.local/share/nvim/site/pack/packer/start/vim-fugitive",
    url = "https://github.com/tpope/vim-fugitive"
  }
}

time([[Defining packer_plugins]], false)
-- Config for: nvim-asciidoc-preview
time([[Config for nvim-asciidoc-preview]], true)
try_loadstring("\27LJ\2\nB\0\0\3\0\3\0\a6\0\0\0'\2\1\0B\0\2\0029\0\2\0004\2\0\0B\0\2\1K\0\1\0\nsetup\21asciidoc-preview\frequire\0", "config", "nvim-asciidoc-preview")
time([[Config for nvim-asciidoc-preview]], false)
<<<<<<< HEAD
-- Config for: mini.nvim
time([[Config for mini.nvim]], true)
try_loadstring("\27LJ\2\nn\0\0\4\0\5\0\f6\0\0\0'\2\1\0B\0\2\0029\1\2\0005\3\3\0B\1\2\0016\1\0\0'\3\4\0B\1\2\0029\1\2\1B\1\1\1K\0\1\0\15mini.icons\1\0\1\14use_icons\2\nsetup\20mini.statusline\frequire\0", "config", "mini.nvim")
time([[Config for mini.nvim]], false)
-- Config for: oil-lsp-diagnostics.nvim
time([[Config for oil-lsp-diagnostics.nvim]], true)
try_loadstring("\27LJ\2\n�\2\0\0\4\0\b\0\v6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\3\0005\3\4\0=\3\5\0025\3\6\0=\3\a\2B\0\2\1K\0\1\0\23diagnostic_symbols\1\0\4\tinfo\b\nerror\b\twarn\b\thint\t󰌶\22diagnostic_colors\1\0\4\tinfo\19DiagnosticInfo\nerror\20DiagnosticError\twarn\19DiagnosticWarn\thint\19DiagnosticHint\1\0\4\ncount\2\22diagnostic_colors\0\16parent_dirs\2\23diagnostic_symbols\0\nsetup\24oil-lsp-diagnostics\frequire\0", "config", "oil-lsp-diagnostics.nvim")
=======
-- Config for: oil-lsp-diagnostics.nvim
time([[Config for oil-lsp-diagnostics.nvim]], true)
try_loadstring("\27LJ\2\n�\2\0\0\4\0\b\0\v6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\3\0005\3\4\0=\3\5\0025\3\6\0=\3\a\2B\0\2\1K\0\1\0\23diagnostic_symbols\1\0\4\tinfo\b\twarn\b\nerror\b\thint\t󰌶\22diagnostic_colors\1\0\4\tinfo\19DiagnosticInfo\twarn\19DiagnosticWarn\nerror\20DiagnosticError\thint\19DiagnosticHint\1\0\4\23diagnostic_symbols\0\22diagnostic_colors\0\ncount\2\16parent_dirs\2\nsetup\24oil-lsp-diagnostics\frequire\0", "config", "oil-lsp-diagnostics.nvim")
>>>>>>> ceb5c97 (Update)
time([[Config for oil-lsp-diagnostics.nvim]], false)
-- Config for: oil.nvim
time([[Config for oil.nvim]], true)
try_loadstring("\27LJ\2\n1\0\0\3\0\3\0\0066\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\1K\0\1\0\nsetup\boil\frequire\0", "config", "oil.nvim")
time([[Config for oil.nvim]], false)
<<<<<<< HEAD
-- Config for: Comment.nvim
time([[Config for Comment.nvim]], true)
try_loadstring("\27LJ\2\n5\0\0\3\0\3\0\0066\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\1K\0\1\0\nsetup\fComment\frequire\0", "config", "Comment.nvim")
time([[Config for Comment.nvim]], false)
=======
-- Config for: nvim-treesitter
time([[Config for nvim-treesitter]], true)
try_loadstring("\27LJ\2\n:\0\0\3\0\4\0\0066\0\0\0006\2\1\0009\2\2\0029\2\3\2B\0\2\1K\0\1\0\nstart\15treesitter\bvim\npcall�\1\1\0\5\0\n\0\0146\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\0016\0\3\0009\0\4\0009\0\5\0'\2\6\0005\3\b\0003\4\a\0=\4\t\3B\0\3\1K\0\1\0\rcallback\1\0\1\rcallback\0\0\rFileType\24nvim_create_autocmd\bapi\bvim\nsetup\20nvim-treesitter\frequire\0", "config", "nvim-treesitter")
time([[Config for nvim-treesitter]], false)
>>>>>>> ceb5c97 (Update)
-- Config for: tokyonight.nvim
time([[Config for tokyonight.nvim]], true)
try_loadstring("\27LJ\2\n:\0\0\3\0\3\0\0056\0\0\0009\0\1\0'\2\2\0B\0\2\1K\0\1\0\27colorscheme tokyonight\bcmd\bvim\0", "config", "tokyonight.nvim")
time([[Config for tokyonight.nvim]], false)
<<<<<<< HEAD
=======
-- Config for: mini.nvim
time([[Config for mini.nvim]], true)
try_loadstring("\27LJ\2\nn\0\0\4\0\5\0\f6\0\0\0'\2\1\0B\0\2\0029\1\2\0005\3\3\0B\1\2\0016\1\0\0'\3\4\0B\1\2\0029\1\2\1B\1\1\1K\0\1\0\15mini.icons\1\0\1\14use_icons\2\nsetup\20mini.statusline\frequire\0", "config", "mini.nvim")
time([[Config for mini.nvim]], false)
-- Config for: Comment.nvim
time([[Config for Comment.nvim]], true)
try_loadstring("\27LJ\2\n5\0\0\3\0\3\0\0066\0\0\0'\2\1\0B\0\2\0029\0\2\0B\0\1\1K\0\1\0\nsetup\fComment\frequire\0", "config", "Comment.nvim")
time([[Config for Comment.nvim]], false)
>>>>>>> ceb5c97 (Update)

_G._packer.inside_compile = false
if _G._packer.needs_bufread == true then
  vim.cmd("doautocmd BufRead")
end
_G._packer.needs_bufread = false

if should_profile then save_profiles() end

end)

if not no_errors then
  error_msg = error_msg:gsub('"', '\\"')
  vim.api.nvim_command('echohl ErrorMsg | echom "Error in packer_compiled: '..error_msg..'" | echom "Please check your config for correctness" | echohl None')
end
