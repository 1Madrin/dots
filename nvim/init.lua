require("config.lazy")
require("config.keymaps")

vim.o.number = true
vim.o.relativenumber = true

vim.cmd("colorscheme gruvbox")
vim.cmd("set tabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set expandtab")
vim.cmd("set smartindent")
vim.cmd("set scrolloff=50")
vim.opt.clipboard = "unnamedplus"

vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = "LSP Code Action" })
vim.keymap.set('v', '<leader>ca', vim.lsp.buf.code_action, { desc = "LSP Code Action" })

vim.keymap.set('n', '<leader>cf', function()
    vim.lsp.buf.format()
end, { desc = "LSP Code format" })

vim.keymap.set('n', '<leader>ce', function()
    vim.diagnostic.setqflist()
end, { desc = "LSP Code Quickfixes" })

vim.keymap.set('v', '<leader>ce', function()
    vim.diagnostic.setqflist()
end, { desc = "LSP Code Quickfixes" })
