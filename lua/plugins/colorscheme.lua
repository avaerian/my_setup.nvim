return {
    -- Colorscheme
    --[[{
        "datsfilipe/vesper.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.o.background = "dark"
            vim.cmd.colorscheme('vesper')
        end,
    },]]--

    {
        "bettervim/yugen.nvim",
        config = function()
            --vim.cmd.colorscheme('yugen')
        end,
    },

    {
        "chriskempson/base16-vim",
        config = function() end,
        --NOTE: base16-eighties is a super nice colorscheme
    },

    {
        "andreasvc/vim-256noir",
        config = function()
            --vim.o.background = "light"
            --vim.cmd.colorscheme("256_noir")
        end,
    },

    {
        "xqinx/mira.vim",
        config = function()
            --vim.o.background = "light"
            --vim.cmd.colorscheme('mira')
        end,
    },

    {
        "jaredgorski/Mies.vim",
        config = function()
            --[[
            vim.o.background = "light" -- or "dark"
            vim.cmd.colorscheme("mies")
            ]]--
        end
    },

    {
        "blazkowolf/gruber-darker.nvim",
        opts = {
            bold = true,
            invert = {
                signs = false,
                tabline = false,
                visual = false,
            },
            italic = {
                strings = true,
                comments = true,
                operators = false,
                folds = true,
            },
            undercurl = true,
            underline = true,
        },
        config = function()
            vim.o.background = "dark"
            vim.cmd.colorscheme("gruber-darker")
        end,
        lazy = false,
        priority = 1000,
    },
}
