-- lua/plugins/live-server.lua
return {
  "barrett-ruth/live-server.nvim",

  -- This command will run automatically when the plugin is installed
  build = "npm install -g live-server",

  -- lazy-load the plugin when you run its commands
  cmd = { "LiveServerStart", "LiveServerStop" },

  -- a simple way to run the default setup function
  config = true,

  -- your custom keymaps
  keys = {
    {
      "<leader>ls", -- "leader" + "l" + "s" (Live Server Start)
      "<cmd>LiveServerStart<cr>",
      desc = "Start Live Server",
    },
    {
      "<leader>lx", -- "leader" + "l" + "x" (eXit Live Server)
      "<cmd>LiveServerStop<cr>",
      desc = "Stop Live Server",
    },
  },
}
