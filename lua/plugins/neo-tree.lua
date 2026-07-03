return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
    },

    opts = {
        filesystem = {
            window = {
                position = "left",
            },

            filtered_items = {
                visible = true,
                hide_dotfiles = true,
                hide_gitignored = true,
                hide_ignored = true,
            },

            hijack_netrw_behavior = "open_current",
        },
    },

    lazy = false,
}
