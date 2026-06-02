require('options')

vim.pack.add({
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvimdev/dashboard-nvim',
    'https://github.com/folke/which-key.nvim',
    'https://github.com/folke/snacks.nvim',
    'https://github.com/saghen/blink.lib',
    'https://github.com/saghen/blink.cmp',
    'https://github.com/j-hui/fidget.nvim',
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/mason-org/mason.nvim',
    'https://github.com/mason-org/mason-lspconfig.nvim',
    'https://github.com/nvim-lualine/lualine.nvim',
    'https://github.com/tpope/vim-fugitive',
    --{ src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range('3') },
    'https://github.com/nvim-tree/nvim-tree.lua',
    'https://github.com/nvim-telescope/telescope.nvim',
    { src = 'https://github.com/nvim-lua/plenary.nvim' },
    'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
    'https://github.com/MunifTanjim/nui.nvim',
    'https://github.com/rebelot/kanagawa.nvim',
    { src = 'https://github.com/mrcjkb/rustaceanvim', version = vim.version.range('^9') },
})

require('nvim-web-devicons').setup()

require('kanagawa').setup({
    theme = "dragon",
    background = {
        dark = "dragon",
        light = "lotus",
    },
})

vim.cmd.colorscheme("kanagawa")

require('nvim-treesitter').setup()
require('blink.cmp').setup()
require('mason').setup()
require('mason-lspconfig').setup()

require('lsp')

require('fidget').setup()

require('lualine').setup({
    options = { theme = "tomorrow_night" }
})

require('dashboard').setup({
    theme = 'hyper',
    hide = {
        statusline = true,
        tabline = true,
        winbar = true,
    },
    preview = {
        command,
        file_path,
        file_height,
        file_width,
    }
})

require('which-key').setup()

require('snacks').setup({
    animate = { enabled = true },
	bigfile = { enabled = true },
	dashboard = { enabled = false }, --depends on lazy.nvim unfortuntately
    dim = { enabled = true },
    explorer = { enabled = false, replace_netrw = false },
	image = { enabled = true },
	indent = { enabled = true },
	input = { enabled = true },
	layout = { enabled = true },
	notifier = { enabled = true },
	quickfile = { enabled = true },
	scope = { enabled = true },
	scratch = { enabled = true },
	scroll = { enabled = true },
	statuscolumn = { enabled = true },
    picker = { enabled = true },
    terminal = { enabled = true },
	toggle = { enabled = true },
	words = { enabled = true },
})

require('telescope').setup({
    extensions = {
        fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
        }
    }
})
--require('telescope').load_extension('fzf')

require('nvim-tree').setup()

--[[require('neo-tree').setup({
    enable_git_status = true,
    enable_diagnostics = true,
    sort_case_insensitive = false,
    
    file_size = {
        enabled = true,
        width = 12,
        required_width = 64,
    },

    type = {
        enabled = true,
        width = 10,
        required_width = 122,
    },

    last_modified = {
        enabled = true,
        width = 20,
        required_width = 88,
    },

    created = {
        enabled = true,
        width = 20,
        required_width = 110
    },

    symlink_target = {
        enabled = false,
    },

    filesystem = {
        hijack_netrw_behavior = "open_current",
        filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = false,
            hide_ignored = false,
        },
    },

    buffers = {
        follow_current_file = {
            enabled = true,
            leave_dirs_open = false,
        }
    },
})]]--

