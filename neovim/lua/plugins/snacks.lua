return {
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    dependencies = {
      -- Pretty icons, requires a Nerd Font.
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    opts = {
      input = { enabled = true },    -- nicer input box, used by opencode.nvim
      terminal = { enabled = true }, -- side terminal, used by opencode.nvim
      picker = {
        enabled = true,
        layout = {
          preset = 'telescope'
        },
        ui_select = true, -- replaces telescope-ui-select
        icons = { files = { enabled = vim.g.have_nerd_font == true } },
        sources = {
          files = {
            hidden = true,
            -- These are globs matching whole names, not Lua patterns.
            exclude = { 'node_modules', '.git', 'env', 'venv' },
          },
        },
        win = {
          input = {
            keys = {
              -- Open in a vertical split, same as your Telescope mapping
              ['<c-y>'] = { 'edit_vsplit', mode = { 'i' } },
            },
          },
        },
      },
    },
    keys = {
      { '<leader>sh',       function() Snacks.picker.help() end,         desc = '[S]earch [H]elp' },
      { '<leader>sk',       function() Snacks.picker.keymaps() end,      desc = '[S]earch [K]eymaps' },
      { '<leader>sf',       function() Snacks.picker.smart() end,        desc = '[S]earch [F]iles' },
      { '<leader>ss',       function() Snacks.picker.pickers() end,      desc = '[S]earch [S]elect Picker' },
      { '<leader>sw',       function() Snacks.picker.grep_word() end,    desc = '[S]earch current [W]ord' },
      { '<leader>sg',       function() Snacks.picker.grep() end,         desc = '[S]earch by [G]rep' },
      { '<leader>sd',       function() Snacks.picker.diagnostics() end,  desc = '[S]earch [D]iagnostics' },
      { '<leader>sr',       function() Snacks.picker.resume() end,       desc = '[S]earch [R]esume' },
      { '<leader>s.',       function() Snacks.picker.recent() end,       desc = '[S]earch Recent Files ("." for repeat)' },
      { '<leader><leader>', function() Snacks.picker.buffers() end,      desc = '[ ] Find existing buffers' },
      { '<leader>sb',       function() Snacks.picker.buffers() end,      desc = '[S]earch Buffers' },
      { '<leader>s/',       function() Snacks.picker.grep_buffers() end, desc = '[S]earch [/] in Open Files' },
      {
        '<leader>/',
        function()
          Snacks.picker.lines { layout = { preset = 'select', preview = false } }
        end,
        desc = '[/] Fuzzily search in current buffer',
      },
      {
        '<leader>sn',
        function()
          Snacks.picker.files { cwd = vim.fn.stdpath 'config' }
        end,
        desc = '[S]earch [N]eovim files',
      },
      {
        '<leader>sj',
        function()
          Snacks.picker.files { cwd = vim.fn.expand '~/workspace/JohnSnowLabs' }
        end,
        desc = '[S]earch [J]ohnSnowlabs',
      },
    },
  },
}
