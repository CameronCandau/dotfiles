vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.exrc = false
vim.opt.path:append('**')
vim.opt.wildignore:append('*/.git/*')
vim.opt.grepprg = 'rg --vimgrep --smart-case'
vim.opt.grepformat = '%f:%l:%c:%m'
vim.opt.autocomplete = true
vim.opt.complete:append('o')

local picker = require('fzf-lua')
picker.setup({
  files = { cmd = "rg --files --hidden --glob '!.git'" },
  grep = {
    rg_opts = "--column --line-number --no-heading --color=always --smart-case --hidden --glob '!.git' -e",
  },
})
vim.keymap.set('n', '<Space>sf', picker.files, { desc = 'Search files' })
vim.keymap.set('n', '<Space>sg', picker.live_grep, { desc = 'Search file contents' })

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {
      buffer = event.buf,
      desc = 'Go to definition',
    })
  end,
})
