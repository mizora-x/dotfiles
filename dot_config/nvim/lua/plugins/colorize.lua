return {
    {
        -- norcalli/nvim-colorizer.lua は2020年から更新が止まっており、Nvim 0.13 で
        -- 削除された vim.tbl_flatten を呼んで起動時に警告が出るため、メンテされている
        -- フォーク（モジュール名は同じ `colorizer`）に切り替えた。
        'catgoose/nvim-colorizer.lua',
        event = 'BufReadPre',
        opts = {},
    },
}
