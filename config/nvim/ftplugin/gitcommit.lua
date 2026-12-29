vim.opt_local.wrap = false
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.spell = true
vim.opt_local.textwidth = 72

-- save the message and cancel the commit, reopen it with git resume
vim.keymap.set('n', '<leader>q', '<cmd>write | cquit<CR>', { buffer = true })

-- git resume only commits on exit code 10, so that :q and :q! cancel
if vim.env.GIT_RESUME then
    vim.keymap.set('n', 'ZZ', '<cmd>write | cquit 10<CR>', { buffer = true })

    -- :wq :x :xit :wqa :xa, with or without !, but not :exit, which saves and cancels
    local quits = vim.regex([[^\s*\(wqa\%[ll]\|xa\%[ll]\|wq\|x\%[it]\)!\?\s*$]])
    vim.keymap.set('c', '<CR>', function()
        local line = vim.fn.getcmdline()
        if vim.fn.getcmdtype() ~= ':' or not quits:match_str(line) then
            return '<CR>'
        end
        local write = line:find('a') and 'wall' or 'write'
        local bang = line:find('!') and '!' or ''
        return '<C-e><C-u>' .. write .. bang .. ' | cquit 10<CR>'
    end, { buffer = true, expr = true })
end
