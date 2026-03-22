vim.wo.number = true
vim.o.relativenumber = true
vim.o.clipboard = 'unnamed'
vim.o.wrap = false -- Display lines as one long line
vim.o.linebreak = true -- Companion to wrap, don't split worlds
vim.o.mouse = 'a' -- Enable mouse mode
vim.o.autoindent = true -- copy indent from current line when starting new on
vim.o.ignorecase = true -- Case-insensitive searching UNLESS \C or capital in search
vim.o.smartcase = true -- smart case
vim.o.shiftwidth = 4 -- the number of spaces inserted for each indentation
vim.o.tabstop = 4 -- insert n spaces for a tab
vim.o.softtabstop = 4 -- Number of spaces that a tab counts for while performing editing operations
vim.o.expandtab = true -- convert tabs to spaces

vim.g.sleuth_json_heuristics = 0
vim.g.sleuth_jsonc_heuristics = 0

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'json', 'jsonc' },
    callback = function()
        vim.bo.shiftwidth = 2
        vim.bo.tabstop = 2
        vim.bo.softtabstop = 2
        vim.bo.equalprg = 'prettier --parser json'
    end,
})
