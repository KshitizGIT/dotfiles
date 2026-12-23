return {
  'linux-cultist/venv-selector.nvim',
  dependencies = {
    'neovim/nvim-lspconfig',
    { 'folke/snacks.nvim' },
  },
  ft = 'python',                            -- Load when opening Python files
  keys = {
    { '<leader>v', '<cmd>VenvSelect<cr>' }, -- Open picker on keymap
  },
  opts = {                                  -- this can be an empty lua table - just showing below for clarity.
    options = {
      pickers = 'snacks',                   -- use snacks.nvim for the picker
    },
    search = {},                            -- if you add your own searches, they go here.
  },
}
