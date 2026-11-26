return {
  'sindrets/diffview.nvim',
  keys = {
    { '<leader>du', '<cmd>DiffviewOpen -uno<cr>' },
    { '<leader>ds', '<cmd>DiffviewOpen HEAD^!<cr>' },
    { '<leader>dc', '<cmd>DiffviewClose<cr>' },
    { '<leader>dl', ':DiffviewFileHistory<cr>', mode = {'n', 'v'} },
  }
}
