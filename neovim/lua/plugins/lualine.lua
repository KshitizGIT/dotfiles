return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = function(_, opts)
    local lazy_status = require('lazy.status')
    opts.sections = opts.sections or {}
    opts.sections.lualine_x = {
      {
        function()
          return lazy_status.updates() .. " package(s)"
        end,
        cond = lazy_status.has_updates,
        color = { fg = '#ff9e64' },
      },
      function()
        return ' ' .. vim.uv.os_gethostname()
      end,
      'encoding',
      'fileformat',
      'filetype',
    }
  end,
}
