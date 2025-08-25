return {
  "akinsho/toggleterm.nvim",
  keys = {
    -- Run current file and focus terminal
    {
      "<leader>rr",
      function()
        local runners = {
          cpp = function()
            local source = vim.fn.shellescape(vim.fn.expand("%:p"))
            local output = vim.fn.shellescape(vim.fn.expand("%:p:r") .. (vim.fn.has("win32") == 1 and ".exe" or ""))
            return string.format("g++ %s -o %s && %s", source, output, output)
          end,
          python = function()
            return "python " .. vim.fn.shellescape(vim.fn.expand("%"))
          end,
          javascript = function()
            return "node " .. vim.fn.shellescape(vim.fn.expand("%"))
          end,
          typescript = function()
            return "ts-node " .. vim.fn.shellescape(vim.fn.expand("%"))
          end,
          lua = function()
            return "lua " .. vim.fn.shellescape(vim.fn.expand("%"))
          end,
          go = function()
            return "go run " .. vim.fn.shellescape(vim.fn.expand("%"))
          end,
          rust = function()
            return "cargo run"
          end,
          java = function()
            local file = vim.fn.shellescape(vim.fn.expand("%"))
            local class = vim.fn.expand("%:t:r")
            return string.format("javac %s && java %s", file, class)
          end,
          sh = function()
            return "bash " .. vim.fn.shellescape(vim.fn.expand("%"))
          end,
        }

        local ft = vim.bo.filetype
        local cmd = runners[ft] and runners[ft]() or nil

        if not cmd then
          vim.notify("No runner configured for filetype: " .. ft, vim.log.levels.WARN)
          return
        end

        local Terminal = require("toggleterm.terminal").Terminal

        -- Create reusable float terminal
        if not _G.RunnerTerm then
          _G.RunnerTerm = Terminal:new({
            direction = "float",
            close_on_exit = false,
            auto_scroll = true,
            float_opts = {
              border = "rounded",
              width = function()
                return math.floor(vim.o.columns * 0.9)
              end,
              height = function()
                return math.floor(vim.o.lines * 0.8)
              end,
            },
          })
        end

        local final_cmd = "cd " .. vim.fn.shellescape(vim.fn.expand("%:p:h")) .. " && " .. cmd

        -- Open terminal and run command
        _G.RunnerTerm:open()
        _G.RunnerTerm:send(final_cmd, true)

        -- Focus the terminal window after a short delay
        vim.defer_fn(function()
          if _G.RunnerTerm and _G.RunnerTerm.window then
            vim.api.nvim_set_current_win(_G.RunnerTerm.window)
            vim.cmd("startinsert!")
          end
        end, 50)
      end,
      desc = "Run current file and focus terminal",
    },

    -- Toggle terminal with focus when opening
    {
      "<leader>rt",
      function()
        if _G.RunnerTerm then
          local was_closed = not _G.RunnerTerm:is_open()
          _G.RunnerTerm:toggle()

          if was_closed then
            -- Focus terminal after opening
            vim.defer_fn(function()
              if _G.RunnerTerm and _G.RunnerTerm.window then
                vim.api.nvim_set_current_win(_G.RunnerTerm.window)
                vim.cmd("startinsert!")
              end
            end, 50)
          end
        else
          vim.notify("Runner terminal not created yet. Run a file first.", vim.log.levels.INFO)
        end
      end,
      desc = "Toggle runner terminal with focus",
    },
  },
}
