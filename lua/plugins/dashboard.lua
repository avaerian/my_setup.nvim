return {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    config = function()
        --[[local logo = [[
            ██╗      █████╗ ███████╗██╗   ██╗██╗   ██╗██╗███╗   ███╗          Z
            ██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║   ██║██║████╗ ████║      Z    
            ██║     ███████║  ███╔╝  ╚████╔╝ ██║   ██║██║██╔████╔██║   z       
            ██║     ██╔══██║ ███╔╝    ╚██╔╝  ╚██╗ ██╔╝██║██║╚██╔╝██║ z         
            ███████╗██║  ██║███████╗   ██║    ╚████╔╝ ██║██║ ╚═╝ ██║           
            ╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝     ╚═══╝  ╚═╝╚═╝     ╚═╝           

        logo = string.rep("\n", 8) .. logo .. "\n\n"

        ]]--

        local logo = vim.fn.system("fortune -s | cowsay")
        --logo = string.rep("\n", 4) .. logo .. "\n\n"

        -- Correct the cowsay text to avoid misaligning characters amongst rows
        local max_len = 0
        local lines = {}
        for i in string.gmatch(logo, "[^\r\n]+") do
            table.insert(lines, i)
            if string.len(i) > max_len then
                max_len = string.len(i)
            end
        end

        for i, str in pairs(lines) do
            lines[i] = str .. string.rep(" ", max_len - string.len(str))
        end

        for _ = 1, 1 do
            table.insert(lines, "")
        end

        require("dashboard").setup({
            theme = "hyper",
            change_to_vcs_root = true,
            config = {
                header = lines, --vim.split(, "\n"),
                shortcut = {
                    {
                        desc = "󰊳 Update",
                        group = "@property",
                        action = "Lazy update",
                        key = "u",
                    },
                    {
                        icon = ' ',
                        icon_hl = '@variable',
                        desc = 'Files',
                        group = 'Label',
                        action = 'Telescope find_files',
                        key = 'f',
                    }
                },
                packages = { enable = true },
                project = { enable = true, limit = 8, icon = 'T', label = '', action = "Telescope find_files cwd=" },
                mru =  { enable = true, limit = 10, icon = 'T', label = '', cwd_only = false },
            },
        })
    end,
    dependencies = { "nvim-tree/nvim-web-devicons" }
}
