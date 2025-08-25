return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,

    opts = {
      variant = "main",
      -- disable_background = true, -- Rose-pine has a built-in option for this!
      styles = {
        bold = true,
        italic = false,
        -- This theme option mainly affects floating windows,
        -- so we override below for full transparency.
        transparency = true,
      },

      highlight_overrides = {
        -- This is the most important line. It makes the background transparent.
        Normal = { bg = "none" },
        NormalNC = { bg = "none" }, -- Background of non-active windows
        -- You can add other groups here for a more comprehensive transparent effect
        EndOfBuffer = { bg = "none" },
        SignColumn = { bg = "none" },
        FoldColumn = { bg = "none" },
        -- Your other overrides are still good!
        NormalFloat = { bg = "#1f1d2e" },
        FloatBorder = { fg = "#49475e" },
      },
    },

    config = function(_, opts)
      require("rose-pine").setup(opts)

      vim.cmd.colorscheme("rose-pine")
    end,
  },
}
