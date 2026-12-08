vim.g.mapleader = ' '

-- coc LSP sockets go here; the default macOS tmpdir path is too long for the socket limit
vim.env.XDG_RUNTIME_DIR = vim.env.XDG_RUNTIME_DIR or "/tmp"

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

local fzf_dir = vim.fn.expand('~/.fzf')
local fzf_spec = { 'junegunn/fzf', name = 'fzf', build = './install --all' }
if vim.fn.isdirectory(fzf_dir) == 1 then
  fzf_spec = { dir = fzf_dir, name = 'fzf', build = './install --all' }
end

local plugins = {
  'rhysd/git-messenger.vim',
  {
    -- git change markers in the sign column, plus hunk navigation and actions
    'lewis6991/gitsigns.nvim',
    lazy = false,
    opts = {
      signs = {
        add = { text = '▌' },
        change = { text = '▌' },
        delete = { text = '🬏' },
        topdelete = { text = '🬀' },
        changedelete = { text = '▌' },
      },
      signs_staged = {
        add = { text = '▌' },
        change = { text = '▌' },
        delete = { text = '🬏' },
        topdelete = { text = '🬀' },
        changedelete = { text = '▌' },
      },
    },
    keys = {
      { '<leader>gn', function() require('gitsigns').nav_hunk('next') end, desc = 'Next git hunk' },
      { '<leader>gp', function() require('gitsigns').nav_hunk('prev') end, desc = 'Previous git hunk' },
      { '<leader>gv', function() require('gitsigns').preview_hunk() end, desc = 'Preview git hunk' },
      { '<leader>ga', function() require('gitsigns').stage_hunk() end, desc = 'Stage git hunk' },
      { '<leader>gd', function() require('gitsigns').reset_hunk() end, desc = 'Undo git hunk' },
    },
  },
  {
    'echasnovski/mini.icons',
    lazy = false,
    config = function()
      require('mini.icons').setup()
      require('mini.icons').mock_nvim_web_devicons()
    end,
  },
  { 'sindrets/diffview.nvim', dependencies = { 'nvim-lua/plenary.nvim' } },
  {
    'NeogitOrg/neogit',
    dependencies = { 'nvim-lua/plenary.nvim', 'sindrets/diffview.nvim' },
    config = true,
    keys = {
      { '<leader>gg', '<cmd>Neogit<cr>', desc = 'Show Neogit UI' },
    },
  },
  { 'miikanissi/modus-themes.nvim', lazy = false, priority = 1000 },
  'tpope/vim-surround',
  'lervag/vimtex',
  fzf_spec,
  { 'junegunn/fzf.vim', dependencies = { 'fzf' } },
  { 'neoclide/coc.nvim', branch = 'release' },
  'vimwiki/vimwiki',
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    ---@type Flash.Config
    opts = {},
    keys = {
      { 's', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end, desc = 'Flash' },
      { 'r', mode = 'o', function() require('flash').remote() end, desc = 'Remote Flash' },
      { '<c-s>', mode = { 'c' }, function() require('flash').toggle() end, desc = 'Toggle Flash Search' },
    },
  },
  { 'echasnovski/mini.pairs', opts = {} },
  { 'stevearc/oil.nvim', opts = { keymaps = { ['q'] = 'actions.close' } } },
  { 'MagicDuck/grug-far.nvim', opts = {} },
  {
    -- parser installer + queries; highlighting and folds are enabled in the FileType autocmd below
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install({
        'bash',
        'c',
        'cpp',
        'java',
        'json',
        'llvm',
        'mlir',
        'python',
        'rust',
        'tablegen',
        'toml',
        'yaml',
      })
    end,
  },
  {
    -- pins the enclosing function/class header at the top of the window
    'nvim-treesitter/nvim-treesitter-context',
    opts = { max_lines = 3 },
  },
{
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
    bigfile = { enabled = true },
    indent = {
      enabled = true,
      indent = { enabled = false },  -- no guides for every indent level
      scope = { char = '▏' },        -- only the scope under the cursor
    },
    input = { enabled = true },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = {
      enabled = false,
      animate = {
        duration = { step = 10, total = 100 }, -- default is total = 200 (lower = faster)
        easing = "linear",
      },
      -- Controls scrolling speed when repeating motions (e.g., holding <C-d>)
      animate_repeat = {
        delay = 100,
        duration = { step = 5, total = 40 }, -- default is total = 50
        easing = "linear",
      },
    },
    words = { enabled = true },
  },
},
}

require('lazy').setup(plugins)
vim.cmd('packadd nvim.undotree')
vim.opt.mouse = 'a'
vim.opt.clipboard:append('unnamedplus')
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.g.git_messenger_floating_win_opts = { border = 'rounded' }
vim.g.git_messenger_popup_content_margins = false
vim.g.git_messenger_always_into_popup = true
vim.g.fzf_preview_window = { 'right:hidden', 'ctrl-/' }
vim.g.fzf_layout = { down = '30%' }
vim.env.FZF_PREVIEW_COMMAND = 'COLORTERM=truecolor bat --style=auto --color=always {}'
vim.env.FZF_DEFAULT_COMMAND = 'rg --files --no-ignore --hidden --follow --glob "!.git/**"'
vim.g.fzf_rg_options = { '--nth', '4..' }
vim.g.fzf_action = {
  ['ctrl-t'] = 'tab split',
  ['ctrl-x'] = 'belowright split',
  ['ctrl-v'] = 'belowright vsplit',
}
vim.g.fzf_history_dir = '~/.local/share/fzf-history'

vim.api.nvim_create_user_command('GGrep', function(opts)
  local cmd = 'git grep --line-number -- ' .. vim.fn.shellescape(opts.args)
  local root = vim.fn.systemlist('git rev-parse --show-toplevel')[1]
  local preview = vim.fn['fzf#vim#with_preview']({ dir = root })
  vim.fn['fzf#vim#grep'](cmd, 0, preview, opts.bang and 1 or 0)
end, { bang = true, nargs = '*' })

vim.filetype.add({
  extension = {
    txt = 'markdown',
    daphne = 'llvm',
    ll = 'llvm', -- built-in detection guesses from content and can pick lifelines
  },
  filename = {
    -- LLVM lit test configs are Python
    ['lit.cfg'] = 'python',
    ['lit.site.cfg'] = 'python',
    ['lit.local.cfg'] = 'python',
  },
})

local user_augroup = vim.api.nvim_create_augroup('UserConfig', { clear = true })

vim.api.nvim_create_autocmd('FileType', {
  group = user_augroup,
  pattern = 'jjdescription',
  callback = function()
    vim.opt_local.textwidth = 72
    vim.opt_local.formatoptions:append('t')
  end,
})

-- Treesitter highlighting and folding for every filetype that has a parser
vim.opt.foldlevelstart = 99 -- open files unfolded
vim.api.nvim_create_autocmd('FileType', {
  group = user_augroup,
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang or not pcall(vim.treesitter.start, args.buf, lang) then
      return
    end
    vim.wo[0][0].foldmethod = 'expr'
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  end,
})

vim.cmd([[
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction
]])

local function show_documentation()
  if vim.tbl_contains({ 'vim', 'help' }, vim.bo.filetype) then
    vim.cmd('h ' .. vim.fn.expand('<cword>'))
  else
    vim.fn.CocAction('doHover')
  end
end

vim.keymap.set('i', '<C-Space>', 'coc#refresh()', { expr = true, silent = true })
vim.keymap.set('n', '<Leader>n', function()
  vim.fn.CocActionAsync('format')
end, { desc = 'Format buffer with coc' })
vim.keymap.set('x', '<Leader>n', '<Plug>(coc-format-selected)', { remap = true })
vim.keymap.set({ 'n', 'x' }, '<leader>m', '<Plug>(coc-format-selected)', { remap = true })
vim.keymap.set(
  'i',
  '<Tab>',
  'coc#pum#visible() ? coc#pum#next(1) : CheckBackspace() ? "\\<Tab>" : coc#refresh()',
  { expr = true }
)
vim.keymap.set(
  'i',
  '<S-Tab>',
  'coc#pum#visible() ? coc#pum#prev(1) : "\\<C-h>"',
  { expr = true }
)
vim.keymap.set(
  'i',
  '<CR>',
  'coc#pum#visible() ? coc#pum#confirm() : "\\<C-g>u\\<CR>\\<c-r>=coc#on_enter()\\<CR>"',
  { expr = true }
)
vim.keymap.set('i', '<C-l>', '<Plug>(coc-snippets-expand)', { remap = true })
vim.keymap.set('n', 'gd', '<Plug>(coc-definition)', { remap = true, silent = true })
vim.keymap.set('n', 'gy', '<Plug>(coc-type-definition)', { remap = true, silent = true })
vim.keymap.set('n', 'gi', '<Plug>(coc-implementation)', { remap = true, silent = true })
vim.keymap.set('n', 'gr', '<Plug>(coc-references)', { remap = true, silent = true })
vim.keymap.set('n', 'rn', '<Plug>(coc-rename)', { remap = true })
vim.keymap.set('n', 'gk', show_documentation, { silent = true })
vim.keymap.set({ 'n', 'x' }, '<leader>a', '<Plug>(coc-codeaction-selected)', { remap = true })
vim.keymap.set('n', '<leader>qf', '<Plug>(coc-fix-current)', { remap = true })
vim.keymap.set('n', '<leader>cc', '<cmd>CocList commands<CR>', { silent = true })
vim.keymap.set('n', '<leader>o', '<cmd>CocOutline<CR>')
vim.keymap.set('n', '<leader>O', '<cmd>CocList --normal outline<CR>', { silent = true, desc = 'Coc outline list' })
vim.keymap.set('n', '<leader>s', '<cmd>CocList -I symbols<CR>', { silent = true })
vim.keymap.set('n', '<leader>j', '<cmd>CocNext<CR>', { silent = true })
vim.keymap.set('n', '<leader>k', '<cmd>CocPrev<CR>', { silent = true })
vim.keymap.set('n', '<leader>cl', '<Plug>(coc-codelens-action)', { silent = true, remap = true })

vim.g.coc_global_extensions = {
  'coc-clangd',
  'coc-format-json',
  'coc-highlight',
  'coc-json',
  '@yaegassy/coc-pyrefly',
  'coc-snippets',
  'coc-texlab',
  'coc-vimlsp',
  'coc-rust-analyzer',
}

vim.keymap.set('n', '<Leader>gb', function()
  vim.o.background = (vim.o.background == 'dark') and 'light' or 'dark'
end)
vim.keymap.set('n', 'n', 'nzzzv')

vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

vim.keymap.set('n', '<leader>gr', '<cmd>diffget REMOTE<CR>')

vim.keymap.set('n', 'q:', ':q')
vim.api.nvim_create_user_command('W', 'w', {})
vim.api.nvim_create_user_command('E', 'e', {})
vim.api.nvim_create_user_command('Q', 'q', {})

vim.keymap.set('n', '<leader>cr', ':%s/\\<<C-r><C-w>\\>/')
vim.keymap.set('v', '<leader>cr', 'y:%s/<C-r>"/')

vim.keymap.set('n', '<left>', '<cmd>5winc ><CR>')
vim.keymap.set('n', '<right>', '<cmd>5winc <<CR>')
vim.keymap.set('n', '<down>', '<cmd>5winc +<CR>')
vim.keymap.set('n', '<up>', '<cmd>5winc -<CR>')

vim.keymap.set('n', 'j', 'gj')
vim.keymap.set('n', 'k', 'gk')

vim.keymap.set({ 'n', 'x' }, '<C-j>', '<C-w>j')
vim.keymap.set({ 'n', 'x' }, '<C-k>', '<C-w>k')
vim.keymap.set({ 'n', 'x' }, '<C-l>', '<C-w>l')
vim.keymap.set({ 'n', 'x' }, '<C-h>', '<C-w>h')

vim.keymap.set('n', '<Leader>h', '<cmd>split<CR>')
vim.keymap.set('n', '<Leader>v', '<cmd>vsplit<CR>')

vim.keymap.set('n', '<leader>b', '<cmd>Buffers<CR>', { silent = true })
vim.keymap.set('n', '<leader><space>', '<cmd>noh<CR>', { silent = true })
vim.keymap.set('n', '<leader>p', '<cmd>Files<CR>', { silent = true })
vim.keymap.set('n', '<leader>t', '<cmd>GFiles<CR>', { silent = true })
vim.keymap.set('n', '<leader>r', '<cmd>Rg<CR>', { silent = true })
vim.keymap.set('n', '<leader>R', '<cmd>RG<CR>', { silent = true })
vim.keymap.set('n', '<Leader>*', ':Rg <C-R><C-W><CR>', { silent = true })
vim.keymap.set('n', '-', '<cmd>Oil<CR>', { desc = 'Open parent directory' })

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")

vim.env.BAT_THEME = 'modus'
vim.opt.wrap = false

vim.g.coc_disable_transparent_cursor = 1
vim.opt.guicursor = 'n-v-c-sm:block,i-ci-ve:ver25-Cursor,r-cr-o:hor20'

vim.api.nvim_create_autocmd('ColorScheme', {
  group = user_augroup,
  callback = function()
    local set_hl = vim.api.nvim_set_hl
    set_hl(0, 'StatusLine', { bg = '#000087', fg = '#ffffff' })
    if vim.o.background == 'light' then
      set_hl(0, 'NormalNC', { bg = '#ffffff' })
    end
    set_hl(0, 'CursorLineNr', { bg = 'none' })
    set_hl(0, 'CursorLine', { bg = 'none' })
    set_hl(0, 'SignColumn', { bg = 'none' })
    set_hl(0, 'LineNr', { bg = 'none' })
    local light = vim.o.background == 'light'
    set_hl(0, 'SnacksIndent', { fg = light and '#e0e0e0' or '#303030' })
    set_hl(0, 'SnacksIndentScope', { fg = light and '#9f9f9f' or '#646464' })
    -- vibrant git signs (green add, blue change, red delete)
    set_hl(0, 'GitSignsAdd', { fg = light and '#22c55e' or '#4ade80' })
    set_hl(0, 'GitSignsChange', { fg = light and '#3b82f6' or '#60a5fa' })
    set_hl(0, 'GitSignsDelete', { fg = light and '#ef4444' or '#f87171' })
    set_hl(0, 'DiffviewStatusAdded', { bg = 'none' })
    set_hl(0, 'DiffviewStatusDeleted', { bg = 'none' })
  end,
})

vim.opt.background = 'light'
vim.cmd.colorscheme('modus')
