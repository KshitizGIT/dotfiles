return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = function(_, opts)
    opts.sections = opts.sections or {}
    opts.sections.lualine_x = {
      function()
        return ' ' .. vim.uv.os_gethostname()
      end,
      'encoding',
      'fileformat',
      'filetype',
    }
  end,
}
