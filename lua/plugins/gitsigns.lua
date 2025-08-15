return {
    'lewis6991/gitsigns.nvim',
    config = function ()
        -- @TODO Настроить сочетания клавиш
        require('gitsigns').setup {
            current_line_blame = true,
        }
    end
}
