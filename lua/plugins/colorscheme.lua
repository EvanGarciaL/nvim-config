return {
    -- "ellisonleao/gruvbox.nvim",
    -- lazy = false,
    -- priority = 1000,
    -- opts = {
    --     transparent_mode = true,
    -- },
    -- config = function(_, opts)
    --     require("gruvbox").setup(opts)
    --     vim.cmd.colorscheme("gruvbox")
    -- end,

    -- "thesimonho/kanagawa-paper",
    -- branch = "neovim",
    -- lazy = false,
    -- priority = 1000,
    -- opts = {
    --     transparent = true,
    --     color_balance = {
    --         ink = { brightness = 0.0, saturation = 0.8 },
    --     },
    -- },
    -- config = function(_, opts)
    --     require("kanagawa-paper").setup(opts)
    --     vim.cmd.colorscheme("kanagawa-paper-ink")
    -- end,

    -- "rebelot/kanagawa.nvim",
    -- lazy = false,
    -- priority = 1000,
    -- opts = {
    --     transparent = true,
    -- },
    -- config = function(_,opts)
    --     require("kanagawa").setup(opts)
    --     vim.cmd.colorscheme("kanagawa-dragon")
    -- end

    -- "ankushbhagats/pastel.nvim",
    -- lazy = false,  -- disable lazy loading
    -- priority = 1000, -- load immediately at startup
    -- opts = {
    --     background = {
    --         -- dark =
    --     },
    --     style = {
    --         transparent = true,
    --     },
    -- },     -- your configuration comes here
    -- config = function(_,opts)
    --     require("pastel").setup(opts)
    --     vim.cmd.colorscheme("pastelmint")
    -- end

    -- "catppuccin/nvim",
    -- lazy = false,    -- disable lazy loading
    -- priority = 1000, -- load immediately at startup
    -- opts = {
    --     flavour = "mocha",
    --     transparent_background = true,
    -- }, -- your configuration comes here
    -- config = function(_, opts)
    --     require("catppuccin").setup(opts)
    --     vim.cmd.colorscheme("catppuccin-nvim")
    -- end

    {
      'sainnhe/gruvbox-material',
      lazy = false,
      priority = 1000,
      config = function()
        -- Optionally configure and load the colorscheme
        -- directly inside the plugin declaration.
        vim.g.gruvbox_material_enable_italic = true
        vim.g.gruvbox_material_transparent_background = 1
        vim.g.gruvbox_material_foreground = 'mix'
        vim.cmd.colorscheme('gruvbox-material')
      end
    }
}
