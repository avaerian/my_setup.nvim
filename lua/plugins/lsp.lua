return {
    { "nvim-tree/nvim-web-devicons", lazy = true },

    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
    },

    { "nvim-treesitter/nvim-treesitter-context" },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            { "neovim/nvim-lspconfig" },
        },
    },

    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        event = "VeryLazy",
        run_on_start = true,
        auto_update = true,
    },

    {
       "mrcjkb/rustaceanvim",
       version = '^9',
       lazy = false,
    },

    {
        "AlexandrosAlexiou/kotlin.nvim",
        ft = { "kotlin" },
        dependencies = {
            "mason.nvim",
            "mason-lspconfig.nvim",
--            "oil.nvim",
        },
        config = function()
            require("kotlin").setup({
                root_markers = {
                    "build.gradle",
                    "build.gradle.kts",
                    "settings.gradle",
                    "gradlew",
                    ".git",
                    "mvnw",
                    "pom.xml",
                },
            })
        end,
    },

    {
        "ManuLinares/nvim-c3",
        build = function()
            require("c3").update()
        end,
        opts = {
            lsp = {
                enable = true,
                cmd = "c3lsp",
                version = "latest",
            },
            formatter = {
                enable = true,
                cmd = "c3fmt",
                format_on_save = false,
                version = "latest",
            },
            highlight = {

            },
        },
        config = true,

    },
}
